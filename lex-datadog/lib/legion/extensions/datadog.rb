# frozen_string_literal: true

require 'legion/extensions/datadog/version'
require 'legion/extensions/datadog/helpers/client'
require 'legion/extensions/datadog/helpers/credential'
require 'legion/extensions/datadog/helpers/response'
require 'legion/extensions/datadog/client'

# Metrics
require 'legion/extensions/datadog/metrics/runners/query'
require 'legion/extensions/datadog/metrics/runners/metadata'

# Logs
require 'legion/extensions/datadog/logs/runners/search'
require 'legion/extensions/datadog/logs/runners/tail'

# Traces
require 'legion/extensions/datadog/traces/runners/apm_search'
require 'legion/extensions/datadog/traces/runners/trace_details'

# Dashboards
require 'legion/extensions/datadog/dashboards/runners/list'
require 'legion/extensions/datadog/dashboards/runners/read'

# Monitors
require 'legion/extensions/datadog/monitors/runners/list'
require 'legion/extensions/datadog/monitors/runners/status'
require 'legion/extensions/datadog/monitors/runners/history'

# SLOs
require 'legion/extensions/datadog/slos/runners/status'
require 'legion/extensions/datadog/slos/runners/objectives'

# Infrastructure
require 'legion/extensions/datadog/infrastructure/runners/hosts'
require 'legion/extensions/datadog/infrastructure/runners/tags'

# Service Catalog
require 'legion/extensions/datadog/service_catalog/runners/services'
require 'legion/extensions/datadog/service_catalog/runners/dependencies'

module Legion
  module Extensions
    module Datadog
      extend Legion::Extensions::Core if Legion::Extensions.const_defined? :Core, false

      def self.default_settings
        {
          site:       'datadoghq.com',
          api_key:    nil,
          app_key:    nil,
          verify_ssl: true
        }
      end
    end
  end
end
