# Project Management MCP Server

## Overview
This MCP server provides integration with popular project management tools, enabling agents to interact with issues, tickets, and project data programmatically.

## Supported Platforms
- **Jira**: Enterprise project management and issue tracking
- **Linear**: Modern development workflow management
- **GitHub Issues**: Git-native issue tracking
- **Asana**: Task and project management

## Features

### Core Capabilities
- Create, read, update, and delete issues/tickets
- Search and filter issues by various criteria
- Manage project boards and workflows
- Track time and effort estimation
- Generate reports and analytics

### Agent-Specific Functions
- **Product Manager**: Roadmap planning, requirement tracking, stakeholder communication
- **UI Developer**: Bug tracking, feature requests, component library issues
- **DevOps Engineer**: Infrastructure tickets, deployment tracking, incident management

## Installation

### Prerequisites
```bash
npm install @modelcontextprotocol/sdk
npm install axios dotenv
```

### Configuration
Create a `.env` file with your API credentials:
```bash
# Jira Configuration
JIRA_URL=https://your-domain.atlassian.net
JIRA_USERNAME=your-email@example.com
JIRA_API_TOKEN=your-jira-api-token

# Linear Configuration  
LINEAR_API_TOKEN=your-linear-api-token

# GitHub Configuration
GITHUB_TOKEN=your-github-personal-access-token
GITHUB_OWNER=your-github-username
GITHUB_REPO=your-repository-name

# Asana Configuration
ASANA_ACCESS_TOKEN=your-asana-access-token
ASANA_WORKSPACE_ID=your-workspace-id
```

## Available Tools

### Issue Management
- `create_issue`: Create a new issue/ticket
- `search_issues`: Search for issues using filters
- `update_issue`: Update an existing issue
- `get_issue`: Get detailed information about a specific issue

### Project Management
- `get_project_status`: Get overall project status and metrics
- `create_sprint`: Create a new sprint/milestone
- `get_team_workload`: Analyze team workload and capacity

### Reporting
- `generate_report`: Generate project reports and analytics

## Usage Examples

### Create an Issue
```bash
claude-code call project-management create_issue \
  --platform=linear \
  --title="User Dashboard Analytics" \
  --description="As a user, I want to see my usage analytics" \
  --priority=high \
  --project=frontend-team
```

### Search Issues
```bash
claude-code call project-management search_issues \
  --platform=jira \
  --priority=high \
  --status="In Progress" \
  --limit=10
```

### Generate Report
```bash
claude-code call project-management generate_report \
  --platform=linear \
  --reportType=velocity \
  --project=mobile-app \
  --timeframe=month
```
