# frozen_string_literal: true

module Legion
  module Extensions
    module Datadog
      module Slos
        module Runners
          module Status
            def status(slo_id:)
              # Datadog SLO Status V2 API
              response = request(:get, "/api/v1/slo/#{slo_id}")
              normalize_response(response)
            end
          end
        end
      end
    end
  end
end
