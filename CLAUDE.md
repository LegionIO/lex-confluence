# lex-confluence

Legion Extension connecting LegionIO to Confluence Cloud via its REST API v2. Provides a modular set of runners for interacting with knowledge bases as tools for Legion agents.

## Architecture

```
Legion::Extensions::Confluence
├── Helpers/
│   └── Client              # ID resolution and XHTML sanitization
├── Spaces/Runners/         # Space discovery and metadata
├── Pages/Runners/          # Page CRUD, Versions, and Attachments
├── Blogposts/Runners/      # Blog content management
├── Comments/Runners/       # Page and Blogpost interaction
└── Users/Runners/          # Identity and user profiles
```

## Key Design Decisions

- **Modular Runner Pattern**: Each API area is isolated in its own runner module to ensure high cohesion and easy testing.
- **Agent-Centric Scope**: Focused on the resources an AI agent needs to navigate and contribute to a knowledge base, stripping out administrative site overhead.
- **v2 API**: Leverages the latest Confluence Cloud REST API v2 for improved performance and consistency.
- **Safe Content**: Implements XHTML sanitization in helpers to ensure agents receive clean, readable text rather than raw storage format.
- **Shared Transport**: Centralized `Client` using `faraday` and `legion-transport` for consistent logging, auth, and retries.
- **Depends on**: faraday, faraday-multipart, legion-cache, legion-crypt, legion-data, legion-json, legion-logging, legion-settings, legion-transport.
