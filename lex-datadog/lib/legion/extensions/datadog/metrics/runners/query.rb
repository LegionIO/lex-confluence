# frozen_string_literal: true

module Legion
  module Extensions
    module Datadog
      module Metrics
        module Runners
          module Query
            def query(query:, from: nil, to: nil, **opts)
              params = { query: query }
              params[:from] = from if from
              params[:to] = to if to
              params.merge!(opts)

              response = request(:get, '/api/v1/query', params: params)
              normalize_response(response)
            end
          end
        end
      end
    end
  end
end
