# frozen_string_literal: true

module Legion
  module Extensions
    module Datadog
      module Traces
        module Runners
          module TraceDetails
            def trace_details(trace_id:)
              # Datadog APM Trace Details V2 API
              response = request(:get, "/api/v2/apm/trace/#{trace_id}")
              normalize_response(response)
            end
          end
        end
      end
    end
  end
end
