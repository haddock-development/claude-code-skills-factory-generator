# Docker Orchestrator Agents Directory

This directory contains Docker orchestration subagents for Claude Code.

## Available Subagents

### docker-orchestrator.md
Intelligent Docker container orchestration system with auto-scaling, resource monitoring, and multi-agent pool management.

#### Usage:
1. Open Claude Code
2. Navigate to `/agents`
3. Select `docker-orchestrator`
4. Use commands like:
   - `orchestrator deploy web-servers`
   - `orchestrator scale-up api-gateway`
   - `orchestrator status`

#### Features:
- Auto-scaling based on CPU, memory, and response time
- Multi-agent pool management (web-servers, api-gateway, batch-processors)
- Real-time resource monitoring
- Load balancing and health management
- Serverless batch processing with auto-termination

## Installation Notes

Subagents are automatically available in Claude Code when placed in this directory with `.md` extension and proper YAML frontmatter.