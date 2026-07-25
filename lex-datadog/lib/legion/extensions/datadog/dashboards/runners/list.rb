# frozen_string_literal: true

module Legion
  module Extensions
    module Datadog
      module Dashboards
        module Runners
          module List
            def list(params: {})
              response = request(:get, '/api/v1/dashboard', params: params)
              normalize_response(response)
            end
          end
        end
      end
    end
  end
end
