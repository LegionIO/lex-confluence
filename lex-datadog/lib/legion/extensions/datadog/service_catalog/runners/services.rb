# frozen_string_literal: true

module Legion
  module Extensions
    module Datadog
      module ServiceCatalog
        module Runners
          module Services
            def list(filter: nil, **opts)
              params = opts
              params[:filter] = filter if filter

              # Datadog Service Catalog API
              response = request(:get, '/api/v2/service_catalog/services', params: params)
              normalize_response(response)
            end
          end
        end
      end
    end
  end
end
