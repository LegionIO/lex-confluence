# frozen_string_literal: true

module Legion
  module Extensions
    module Datadog
      module ServiceCatalog
        module Runners
          module Dependencies
            def dependencies(service_id:)
              # Datadog Service Catalog dependencies API
              response = request(:get, "/api/v2/service_catalog/services/#{service_id}/dependencies")
              normalize_response(response)
            end
          end
        end
      end
    end
  end
end
