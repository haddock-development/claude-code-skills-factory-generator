# MCP Server Builder Reference

- Use when constructing custom MCP servers (FastMCP, Node/TypeScript SDK, Dockerized services).
- Start with `claude_code_mcp_server_instructions/mcp_in_the_sdk.md` for CLI/SDK integration.
- Follow Docker-specific build/deploy guidance in `claude_code_docker_mcp_server_builder_instructions/mcp-builder/`.
- Checklist:
  1. Define tool contract (input/output schemas, error handling).
  2. Provide evaluation scripts (`scripts/evaluation.py`) and sample XML/JSON for automated tests.
  3. Document environment variables and secrets management.
  4. Capture deployment options (Docker Compose, MCP Gateway, Cloud runners).
- Include links to reusable examples under `claude_code_docker_mcp_server_builder_instructions/` when sharing new servers.
