# frozen_string_literal: true

require_relative '../../client'

module Legion
  module Extensions
    module Confluence
      module Users
        module Runners
          module Users
            def get_user(settings:, user_id:)
              client = Legion::Extensions::Confluence::Client.new(settings: settings)
              response = client.request(:get, "/rest/api/v2/users/#{user_id}")

              {
                id: response[:id],
                display_name: response[:displayName],
                email: response[:email]
              }
            end

            def search_users(settings:, query:)
              client = Legion::Extensions::Confluence::Client.new(settings: settings)
              response = client.request(:get, '/rest/api/v2/users', params: { query: query })

              {
                users: response[:results] || [],
                total: response[:_links] ? 'available' : 'unavailable'
              }
            end
          end
        end
      end
    end
  end
end
