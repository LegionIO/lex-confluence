# frozen_string_literal: true

module Legion
  module Extensions
    module Datadog
      module Slos
        module Runners
          module Objectives
            def objectives(slo_id:)
              # Datadog SLO Objectives V2 API
              response = request(:get, "/api/v1/slo/#{slo_id}/objectives")
              normalize_response(response)
            end
          end
        end
      end
    end
  end
end
