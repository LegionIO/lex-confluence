# frozen_string_literal: true

module Legion
  module Extensions
    module Datadog
      module Dashboards
        module Runners
          module Read
            def read(dashboard_id:)
              response = request(:get, "/api/v1/dashboard/#{dashboard_id}")
              normalize_response(response)
            end
          end
        end
      end
    end
  end
end
