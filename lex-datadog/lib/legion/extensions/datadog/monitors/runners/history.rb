# frozen_string_literal: true

module Legion
  module Extensions
    module Datadog
      module Monitors
        module Runners
          module History
            def history(monitor_id:)
              # Datadog API for monitor trigger history
              response = request(:get, "/api/v1/monitor/#{monitor_id}/history")
              normalize_response(response)
            end
          end
        end
      end
    end
  end
end
