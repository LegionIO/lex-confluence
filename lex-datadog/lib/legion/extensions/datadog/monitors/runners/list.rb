# frozen_string_literal: true

module Legion
  module Extensions
    module Datadog
      module Monitors
        module Runners
          module List
            def list(params: {})
              response = request(:get, '/api/v1/monitor', params: params)
              normalize_response(response)
            end
          end
        end
      end
    end
  end
end
