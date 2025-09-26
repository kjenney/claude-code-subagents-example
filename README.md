# Claude Code Subagents & Workflows Example

This project demonstrates how to build software using Claude Code with a combination of subagents and workflows. The system includes specialized personas for different roles in software development, integrated with MCP (Model Context Protocol) servers for enhanced capabilities.

## Architecture Overview

The system is built around three core concepts:

1. **Subagents**: Specialized AI personas with distinct roles and expertise
2. **Workflows**: Orchestrated sequences of tasks that coordinate multiple agents
3. **MCP Servers**: External tools and services that extend agent capabilities

## Project Structure

```
claude-code-subagents-example/
├── agents/                 # Subagent definitions and personas
│   ├── ui-developer.md
│   ├── product-manager.md
│   └── devops-engineer.md
├── workflows/              # Workflow orchestration files
│   ├── feature-development.md
│   ├── deployment-pipeline.md
│   └── bug-triage.md
├── mcp-servers/           # MCP server implementations
│   ├── project-management/
│   ├── deployment-tools/
│   └── code-analysis/
├── config/                # Configuration files
│   ├── claude-code.json
│   └── mcp-config.json
├── examples/              # Example usage scenarios
│   └── sample-project/
└── README.md
```

## Subagents

### UI Developer Agent
- **Role**: Frontend development, UI/UX implementation, responsive design
- **Capabilities**: React/Vue components, CSS frameworks, accessibility
- **Tools**: Code analysis, browser automation, design systems

### Product Manager Agent  
- **Role**: Requirements gathering, feature prioritization, stakeholder communication
- **Capabilities**: User story creation, acceptance criteria, roadmap planning
- **Tools**: Project management integration, analytics, user feedback

### DevOps Engineer Agent
- **Role**: Infrastructure, deployment, monitoring, security
- **Capabilities**: CI/CD pipelines, containerization, cloud platforms
- **Tools**: Deployment automation, monitoring systems, security scanning

## Workflows

### Feature Development Workflow
1. Product Manager defines requirements and user stories
2. UI Developer creates mockups and component architecture
3. DevOps Engineer sets up infrastructure and deployment pipeline
4. Coordinated implementation and testing
5. Automated deployment and monitoring

### Deployment Pipeline Workflow
1. Code quality checks and security scanning
2. Automated testing across environments
3. Infrastructure provisioning and configuration
4. Blue-green deployment strategy
5. Post-deployment monitoring and rollback capabilities

### Bug Triage Workflow
1. Product Manager prioritizes and categorizes issues
2. UI Developer analyzes frontend-related bugs
3. DevOps Engineer investigates infrastructure issues
4. Coordinated resolution and testing
5. Documentation and prevention strategies

## Getting Started

### Prerequisites

1. Install Claude Code CLI tool
2. Set up MCP servers (see individual server READMEs)
3. Configure your development environment

### Quick Start

1. Clone this repository
2. Configure your agents in the `config/claude-code.json` file
3. Start the MCP servers:
   ```bash
   npm run start-mcp-servers
   ```
4. Initialize a workflow:
   ```bash
   claude-code workflow start feature-development
   ```

### Configuration

Edit `config/claude-code.json` to customize:
- Agent personalities and capabilities
- MCP server endpoints
- Workflow triggers and conditions
- Integration settings

## Usage Examples

### Starting a New Feature
```bash
# Initialize feature development workflow
claude-code workflow start feature-development --feature="user-dashboard"

# The system will automatically:
# 1. Assign Product Manager to gather requirements
# 2. Have UI Developer create component structure
# 3. Configure DevOps Engineer to set up deployment
```

### Bug Triage
```bash
# Start bug triage workflow
claude-code workflow start bug-triage --issue-id="BUG-123"

# Agents will coordinate to:
# 1. Analyze and prioritize the issue
# 2. Identify root cause and affected components
# 3. Implement fix and deploy safely
```

### Infrastructure Updates
```bash
# Deploy infrastructure changes
claude-code workflow start deployment-pipeline --env="production"

# DevOps agent will:
# 1. Validate infrastructure changes
# 2. Execute blue-green deployment
# 3. Monitor system health
```

## Integration with MCP Servers

The system includes several MCP servers that extend agent capabilities:

- **Project Management MCP**: Integrates with Jira, Linear, GitHub Issues
- **Deployment Tools MCP**: Interfaces with AWS, GCP, Docker, Kubernetes
- **Code Analysis MCP**: Provides static analysis, security scanning, metrics

## Best Practices

1. **Agent Specialization**: Keep agents focused on their core competencies
2. **Workflow Orchestration**: Use workflows to coordinate complex multi-agent tasks
3. **MCP Integration**: Leverage MCP servers for external tool integration
4. **Monitoring**: Track agent performance and workflow success rates
5. **Feedback Loops**: Implement learning mechanisms for continuous improvement

## Troubleshooting

### Common Issues

1. **MCP Server Connection**: Check server status and configuration
2. **Agent Conflicts**: Review workflow coordination logic
3. **Tool Access**: Verify MCP server permissions and authentication

### Debug Mode
```bash
claude-code --debug workflow start <workflow-name>
```

### Logs
Check logs in:
- `~/.claude-code/logs/agents/`
- `~/.claude-code/logs/workflows/`
- `~/.claude-code/logs/mcp-servers/`

## Contributing

1. Fork the repository
2. Create feature branch
3. Add or modify agent definitions in `agents/`
4. Update workflows in `workflows/`
5. Test with example scenarios
6. Submit pull request

## License

MIT License - see LICENSE file for details

## Support

For questions and support:
- Check the [Claude Code documentation](https://docs.claude.com/en/docs/claude-code)
- Review example workflows in `examples/`
- Open GitHub issues for bugs and feature requests
