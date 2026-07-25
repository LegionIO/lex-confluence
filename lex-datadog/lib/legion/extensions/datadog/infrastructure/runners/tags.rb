# frozen_string_literal: true

module Legion
  module Extensions
    module Datadog
      module Infrastructure
        module Runners
          module Tags
            def list(params: {})
              response = request(:get, '/api/v1/tags', params: params)
              normalize_response(response)
            end
          end
        end
      end
    end
  end
end
