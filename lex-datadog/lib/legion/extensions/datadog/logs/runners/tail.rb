# frozen_string_literal: true

module Legion
  module Extensions
    module Datadog
      module Logs
        module Runners
          module Tail
            def tail(query:, **opts)
              params = { query: query }
              params.merge!(opts)

              # Datadog Log Tail V2 API
              response = request(:get, '/api/v2/logs/events/tail', params: params)
              normalize_response(response)
            end
          end
        end
      end
    end
  end
end
