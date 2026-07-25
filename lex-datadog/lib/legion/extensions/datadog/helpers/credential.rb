# frozen_string_literal: true

module Legion
  module Extensions
    module Datadog
      module Helpers
        module Credential
          def resolve_credentials(api_key: nil, app_key: nil)
            return { api_key: api_key, app_key: app_key } if api_key && app_key

            resolve_vault ||
              resolve_settings ||
              resolve_env ||
              {}
          end

          private

          def resolve_vault
            return nil unless defined?(Legion::Crypt)

            api = Legion::Crypt.get('datadog/api_key')
            app = Legion::Crypt.get('datadog/app_key')
            api && app ? { api_key: api, app_key: app } : nil
          rescue StandardError
            nil
          end

          def resolve_settings
            settings = Legion::Settings[:datadog] || {}
            api = settings[:api_key]
            app = settings[:app_key]
            api && app ? { api_key: api, app_key: app } : nil
          end

          def resolve_env
            api = ENV['DD_API_KEY']
            app = ENV['DD_APP_KEY']
            api && app ? { api_key: api, app_key: app } : nil
          end
        end
      end
    end
  end
end
