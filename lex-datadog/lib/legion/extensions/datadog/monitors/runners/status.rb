# frozen_string_literal: true

module Legion
  module Extensions
    module Datadog
      module Monitors
        module Runners
          module Status
            def status(monitor_id:)
              response = request(:get, "/api/v1/monitor/#{monitor_id}")
              normalize_response(response)
            end
          end
        end
      end
    end
  end
end
