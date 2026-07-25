# frozen_string_literal: true

require_relative '../../client'

module Legion
  module Extensions
    module Confluence
      module Blogposts
        module Runners
          module Blogposts
            def list_blogposts(settings:)
              client = Legion::Extensions::Confluence::Client.new(settings: settings)
              response = client.request(:get, '/rest/api/v2/blogposts')

              {
                blogposts: response[:results] || [],
                total: response[:_links] ? 'available' : 'unavailable'
              }
            end

            def get_blogpost(settings:, id:)
              client = Legion::Extensions::Confluence::Client.new(settings: settings)
              response = client.request(:get, "/rest/api/v2/blogposts/#{id}?body-format=storage")

              {
                id: response[:id],
                title: response[:title],
                body: response.dig(:body, :storage, :value)
              }
            end
          end
        end
      end
    end
  end
end
