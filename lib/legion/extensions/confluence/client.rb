# frozen_string_literal: true

require 'faraday'
require 'legion/json'
require_relative 'helpers/client'

module Legion
  module Extensions
    module Confluence
      class Error < StandardError; end

      class Client
        extend Helpers::Client

        def initialize(settings:)
          @settings = settings
          @base_url = settings[:confluence_base_url] # e.g., "https://your-domain.atlassian.net/wiki"
          @token = settings[:confluence_api_token]
        end

        def request(method, path, params: {}, body: {})
          response = connection.send(method, path) do |req|
            req.params = params
            req.body = Legion::JSON.dump(body) if body.any?
          end

          handle_response(response)
        rescue Faraday::Error => e
          raise Error, "Confluence Transport Error: #{e.message}"
        end

        private

        def connection
          @connection ||= Faraday.new(url: @base_url) do |f|
            f.request :multipart
            f.request :url_encoded
            f.headers['Authorization'] = "Bearer #{@token}"
            f.headers['Content-Type'] = 'application/json'
            f.headers['Accept'] = 'application/json'
            f.adapter Faraday.default_adapter
          end
        end

        def handle_response(response)
          case response.status
          when 200..299
            Legion::JSON.load(response.body)
          when 404
            raise Error, "Confluence Resource Not Found (404): #{response.env.url}"
          when 429
            raise Error, "Confluence Rate Limit Exceeded (429)"
          else
            raise Error, "Confluence API Error (#{response.status}): #{response.body}"
          end
        end
      end
    end
  end
end
