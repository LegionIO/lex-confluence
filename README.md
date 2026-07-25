# lex-confluence

Legion Extension connecting LegionIO to Confluence Cloud via its REST API v2.

## Features

- **Space Management**: Discover and retrieve metadata for Confluence spaces.
- **Page Operations**: Full CRUD support for pages, including content retrieval.
- **Version Control**: Access and retrieve specific versions of pages.
- **Attachments**: Upload, list, and download attachments.
- **Blogposts**: Interact with Confluence blog content.
- **Comments**: Read and create comments on pages and blogposts.
- **User Discovery**: Search for and retrieve user profiles.

## Installation

Add the gem to your Gemfile:
```ruby
gem 'lex-confluence'
```

## Configuration

Configure the extension via `Legion::Settings`:
```ruby
Legion::Settings[:confluence] = {
  confluence_base_url: 'https://your-domain.atlassian.net/wiki',
  confluence_api_token: 'your-api-token'
}
```
