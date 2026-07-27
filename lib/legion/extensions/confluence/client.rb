# frozen_string_literal: true

require 'faraday'
require 'faraday/multipart'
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
          # Ensure base_url ends with a slash to avoid Faraday replacing the path
          url = settings[:confluence_base_url]
          @base_url = url.end_with?('/') ? url : "#{url}/"
          @token = settings[:confluence_api_token]
        end

        def request(method, path, params: {}, body: {})
          # Remove leading slash to ensure path is appended to base_url
          normalized_path = path.delete_prefix('/')

          response = connection.send(method, normalized_path) do |req|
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
