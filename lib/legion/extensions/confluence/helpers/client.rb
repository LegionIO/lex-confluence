# frozen_string_literal: true

module Legion
  module Extensions
    module Confluence
      module Helpers
        module Client
          # Resolves the page ID to a standard format.
          # Currently validates that it is either numeric or a UUID.
          def confluence_resolve_page_id(id)
            return id if id.to_s.match?(/^\d+$/)
            return id if id.to_s.match?(/^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i)

            raise ArgumentError, "Invalid Confluence Page ID format: #{id}"
          end

          # Strips XHTML tags from Confluence storage format to provide clean text to the agent.
          def confluence_sanitize_content(xhtml)
            return '' if xhtml.nil? || xhtml.empty?

            xhtml.gsub(/<[^>]*>/, ' ').gsub(/\s+/, ' ').strip
          end
        end
      end
    end
  end
end
