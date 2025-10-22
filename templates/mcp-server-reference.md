# MCP Server Quick Reference

- Connect Claude Code to external tools via Model Context Protocol.
- Step-by-step setup: `claude_code_mcp_server_instructions/connect_claude_code_to_tools_via_mcp.md`
- SDK usage patterns: `claude_code_mcp_server_instructions/mcp_in_the_sdk.md`
- Recommended workflow:
  1. List required transports (stdio, HTTP, SSE) and credentials.
  2. Document `.mcp.json` entries and environment variables.
  3. Capture validation steps (e.g., `claude mcp list`, test queries).
- Share reusable examples under `claude_code_agent_skill_examples/` when skills depend on MCP tools.
- For Docker-based fleets, see `claude_code_docker_mcp_server_instructions/` and `docker/docker_mcp_toolkit_instructions/overview.md`.
