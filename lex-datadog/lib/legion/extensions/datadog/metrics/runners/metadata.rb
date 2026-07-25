# frozen_string_literal: true

module Legion
  module Extensions
    module Datadog
      module Metrics
        module Runners
          module Metadata
            def metadata(metric: nil, **opts)
              path = metric ? "/api/v1/metrics/#{metric}" : '/api/v1/metrics'
              params = opts

              response = request(:get, path, params: params)
              normalize_response(response)
            end
          end
        end
      end
    end
  end
end
