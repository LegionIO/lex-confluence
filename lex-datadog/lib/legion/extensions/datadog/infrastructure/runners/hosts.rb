# frozen_string_literal: true

module Legion
  module Extensions
    module Datadog
      module Infrastructure
        module Runners
          module Hosts
            def list(filter: nil, **opts)
              params = opts
              params[:filter] = filter if filter

              response = request(:get, '/api/v1/infrastructure/hosts', params: params)
              normalize_response(response)
            end
          end
        end
      end
    end
  end
end
