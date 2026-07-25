# frozen_string_literal: true

module Legion
  module Extensions
    module Datadog
      module Helpers
        module Response
          def normalize_response(response)
            # Datadog responses are typically JSON.
            # Legion::JSON.load ensures symbol keys.
            body = Legion::JSON.load(response.body)
            return { data: body } unless body.is_a?(Hash)

            # Datadog API V2 often wraps results in a 'data' key
            if body.key?(:data)
              { data: body[:data], meta: body.slice(:meta) }
            else
              { data: body }
            end
          rescue StandardError => e
            Legion.logger.error("Datadog response normalization failed: #{e.message}")
            { error: e.message, raw: response.body }
          end
        end
      end
    end
  end
end
