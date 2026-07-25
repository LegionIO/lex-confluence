# frozen_string_literal: true

require 'legion/extensions/datadog/helpers/client'
require 'legion/extensions/datadog/helpers/credential'
require 'legion/extensions/datadog/helpers/response'

# Runners
require 'legion/extensions/datadog/metrics/runners/query'
require 'legion/extensions/datadog/metrics/runners/metadata'
require 'legion/extensions/datadog/logs/runners/search'
require 'legion/extensions/datadog/logs/runners/tail'
require 'legion/extensions/datadog/traces/runners/apm_search'
require 'legion/extensions/datadog/traces/runners/trace_details'
require 'legion/extensions/datadog/dashboards/runners/list'
require 'legion/extensions/datadog/dashboards/runners/read'
require 'legion/extensions/datadog/monitors/runners/list'
require 'legion/extensions/datadog/monitors/runners/status'
require 'legion/extensions/datadog/monitors/runners/history'
require 'legion/extensions/datadog/slos/runners/status'
require 'legion/extensions/datadog/slos/runners/objectives'
require 'legion/extensions/datadog/infrastructure/runners/hosts'
require 'legion/extensions/datadog/infrastructure/runners/tags'
require 'legion/extensions/datadog/service_catalog/runners/services'
require 'legion/extensions/datadog/service_catalog/runners/dependencies'

module Legion
  module Extensions
    module Datadog
      class Client
        include Helpers::Client
        include Helpers::Credential
        include Helpers::Response

        # Metrics
        include Metrics::Runners::Query
        include Metrics::Runners::Metadata

        # Logs
        include Logs::Runners::Search
        include Logs::Runners::Tail

        # Traces
        include Traces::Runners::ApmSearch
        include Traces::Runners::TraceDetails

        # Dashboards
        include Dashboards::Runners::List
        include Dashboards::Runners::Read

        # Monitors
        include Monitors::Runners::List
        include Monitors::Runners::Status
        include Monitors::Runners::History

        # SLOs
        include Slos::Runners::Status
        include Slos::Runners::Objectives

        # Infrastructure
        include Infrastructure::Runners::Hosts
        include Infrastructure::Runners::Tags

        # Service Catalog
        include ServiceCatalog::Runners::Services
        include ServiceCatalog::Runners::Dependencies
      end
    end
  end
end
