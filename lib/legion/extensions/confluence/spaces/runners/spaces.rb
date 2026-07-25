# frozen_string_literal: true

require_relative '../../client'

module Legion
  module Extensions
    module Confluence
      module Spaces
        module Runners
          module Spaces
            def list_spaces(settings:)
              client = Legion::Extensions::Confluence::Client.new(settings: settings)
              response = client.request(:get, '/rest/api/v2/spaces')

              {
                spaces: response[:results] || [],
                total: response[:_links] ? 'available' : 'unavailable'
              }
            end

            def get_space(settings:, space_id:)
              client = Legion::Extensions::Confluence::Client.new(settings: settings)
              response = client.request(:get, "/rest/api/v2/spaces/#{space_id}")

              {
                id: response[:id],
                name: response[:name],
                description: response[:description]
              }
            end
          end
        end
      end
    end
  end
end
