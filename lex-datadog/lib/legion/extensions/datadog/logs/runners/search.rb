# frozen_string_literal: true

module Legion
  module Extensions
    module Datadog
      module Logs
        module Runners
          module Search
            def search(query:, from: nil, to: nil, **opts)
              params = { query: query }
              params[:from] = from if from
              params[:to] = to if to
              params.merge!(opts)

              # Datadog Log Search V2 API
              response = request(:get, '/api/v2/logs/events/search', params: params)
              normalize_response(response)
            end
          end
        end
      end
    end
  end
end
