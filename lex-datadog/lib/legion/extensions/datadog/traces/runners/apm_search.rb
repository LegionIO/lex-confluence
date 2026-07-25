# frozen_string_literal: true

module Legion
  module Extensions
    module Datadog
      module Traces
        module Runners
          module ApmSearch
            def apm_search(query:, from: nil, to: nil, **opts)
              params = { query: query }
              params[:from] = from if from
              params[:to] = to if to
              params.merge!(opts)

              # Datadog APM Trace Search V2 API
              response = request(:get, '/api/v2/apm/trace_search', params: params)
              normalize_response(response)
            end
          end
        end
      end
    end
  end
end
