# frozen_string_literal: true

require_relative '../../client'

module Legion
  module Extensions
    module Confluence
      module Pages
        module Runners
          module Versions
            def get_versions(settings:, page_id:)
              client = Legion::Extensions::Confluence::Client.new(settings: settings)
              response = client.request(:get, "/rest/api/v2/pages/#{page_id}/versions")

              {
                versions: response[:results] || [],
                total: response[:_links] ? 'available' : 'unavailable'
              }
            end
          end
        end
      end
    end
  end
end
