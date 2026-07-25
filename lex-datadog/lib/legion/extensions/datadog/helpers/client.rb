# frozen_string_literal: true

module Legion
  module Extensions
    module Datadog
      module Helpers
        module Client
          def connection
            @connection ||= Faraday.new(url: base_url) do |conn|
              conn.request :json
              conn.response :json, content_type: /\bjson$/
              conn.adapter Faraday.default_adapter
              conn.ssl[:verify] = verify_ssl?
            end
          end

          def request(method, path, params: {}, body: nil)
            creds = resolve_credentials(**datadog_settings)

            connection.send(method, path) do |req|
              req.params = params
              req.body = body if body
              req.headers['DD-API-KEY'] = creds[:api_key]
              req.headers['DD-APPLICATION-KEY'] = creds[:app_key]
            end
          end

          private

          def base_url
            site = datadog_settings[:site] || 'datadoghq.com'
            "https://api.#{site}"
          end

          def verify_ssl?
            datadog_settings.fetch(:verify_ssl, true)
          end

          def datadog_settings
            Legion::Extensions::Datadog.default_settings.merge(
              Legion::Settings[:datadog] || {}
            )
          end
        end
      end
    end
  end
end
