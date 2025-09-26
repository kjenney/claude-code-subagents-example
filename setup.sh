#!/bin/bash

# Setup script for Claude Code Subagents Example
# This script helps initialize the development environment

set -e

echo "🚀 Setting up Claude Code Subagents Example..."

# Check if required tools are installed
check_dependencies() {
    echo "📋 Checking dependencies..."
    
    if ! command -v node &> /dev/null; then
        echo "❌ Node.js is required but not installed."
        exit 1
    fi
    
    if ! command -v npm &> /dev/null; then
        echo "❌ npm is required but not installed."
        exit 1
    fi
    
    if ! command -v claude &> /dev/null; then
        echo "❌ Claude Code CLI is required but not installed."
        echo "   Please install from: https://docs.claude.com/en/docs/claude-code"
        exit 1
    fi
    
    echo "✅ All dependencies found"
}

# Install MCP server dependencies
install_mcp_dependencies() {
    echo "📦 Installing MCP server dependencies..."

    # Project Management MCP
    if [ -d "mcp-servers/project-management" ] && [ -f "mcp-servers/project-management/package.json" ]; then
        echo "  Installing project-management dependencies..."
        cd mcp-servers/project-management
        npm install
        npm run build
        cd ../..
    else
        echo "  ⚠️  Skipping project-management (no package.json found)"
    fi

    # Deployment Tools MCP
    if [ -d "mcp-servers/deployment-tools" ] && [ -f "mcp-servers/deployment-tools/package.json" ]; then
        echo "  Installing deployment-tools dependencies..."
        cd mcp-servers/deployment-tools
        npm install
        npm run build
        cd ../..
    else
        echo "  ⚠️  Skipping deployment-tools (no package.json found)"
    fi

    # Code Analysis MCP
    if [ -d "mcp-servers/code-analysis" ] && [ -f "mcp-servers/code-analysis/package.json" ]; then
        echo "  Installing code-analysis dependencies..."
        cd mcp-servers/code-analysis
        npm install
        npm run build
        cd ../..
    else
        echo "  ⚠️  Skipping code-analysis (no package.json found)"
    fi

    echo "✅ MCP server dependencies installed"
}

# Create environment file template
create_env_template() {
    echo "🔧 Creating environment configuration template..."
    
    cat > .env.template << 'EOF'
# Project Management Tools
JIRA_URL=https://your-domain.atlassian.net
JIRA_USERNAME=your-email@example.com
JIRA_API_TOKEN=your-jira-api-token

LINEAR_API_TOKEN=your-linear-api-token

GITHUB_TOKEN=your-github-personal-access-token
GITHUB_OWNER=your-github-username
GITHUB_REPO=your-repository-name

ASANA_ACCESS_TOKEN=your-asana-access-token
ASANA_WORKSPACE_ID=your-workspace-id

# Cloud Platforms
AWS_ACCESS_KEY_ID=your-aws-access-key
AWS_SECRET_ACCESS_KEY=your-aws-secret-key
AWS_REGION=us-east-1

GOOGLE_APPLICATION_CREDENTIALS=/path/to/service-account.json
GOOGLE_CLOUD_PROJECT=your-project-id

# Kubernetes
KUBECONFIG=/path/to/kubeconfig

# Docker
DOCKER_HOST=unix:///var/run/docker.sock
DOCKER_REGISTRY_URL=your-registry-url
DOCKER_REGISTRY_USERNAME=your-username
DOCKER_REGISTRY_PASSWORD=your-password

# Code Analysis Tools  
SONAR_HOST_URL=https://sonarcloud.io
SONAR_TOKEN=your-sonar-token
SONAR_PROJECT_KEY=your-project-key

SNYK_TOKEN=your-snyk-token

CODEQL_PATH=/path/to/codeql
EOF

    echo "✅ Environment template created (.env.template)"
    echo "   Copy to .env and fill in your actual values"
}

# Validate configuration
validate_config() {
    echo "🔍 Validating configuration files..."
    
    if [ ! -f "config/claude-code.json" ]; then
        echo "❌ claude-code.json not found"
        exit 1
    fi
    
    if [ ! -f "config/mcp-config.json" ]; then
        echo "❌ mcp-config.json not found"
        exit 1
    fi
    
    # Validate JSON syntax
    if ! node -e "JSON.parse(require('fs').readFileSync('config/claude-code.json', 'utf8'))" 2>/dev/null; then
        echo "❌ Invalid JSON in claude-code.json"
        exit 1
    fi
    
    if ! node -e "JSON.parse(require('fs').readFileSync('config/mcp-config.json', 'utf8'))" 2>/dev/null; then
        echo "❌ Invalid JSON in mcp-config.json"
        exit 1
    fi
    
    echo "✅ Configuration files validated"
}

# Start MCP servers
start_mcp_servers() {
    echo "🔄 Starting MCP servers..."

    # Create logs directory
    mkdir -p logs

    # Start each MCP server in background
    if [ -f "mcp-servers/project-management/dist/index.js" ] && [ -f "mcp-servers/project-management/package.json" ]; then
        echo "  Starting project-management MCP server..."
        cd mcp-servers/project-management
        npm start > ../../logs/project-management.log 2>&1 &
        echo $! > ../../logs/project-management.pid
        cd ../..
    else
        echo "  ⚠️  Skipping project-management (server not built or no package.json found)"
    fi

    if [ -f "mcp-servers/deployment-tools/dist/index.js" ] && [ -f "mcp-servers/deployment-tools/package.json" ]; then
        echo "  Starting deployment-tools MCP server..."
        cd mcp-servers/deployment-tools
        npm start > ../../logs/deployment-tools.log 2>&1 &
        echo $! > ../../logs/deployment-tools.pid
        cd ../..
    else
        echo "  ⚠️  Skipping deployment-tools (server not built or no package.json found)"
    fi

    if [ -f "mcp-servers/code-analysis/dist/index.js" ] && [ -f "mcp-servers/code-analysis/package.json" ]; then
        echo "  Starting code-analysis MCP server..."
        cd mcp-servers/code-analysis
        npm start > ../../logs/code-analysis.log 2>&1 &
        echo $! > ../../logs/code-analysis.pid
        cd ../..
    else
        echo "  ⚠️  Skipping code-analysis (server not built or no package.json found)"
    fi

    sleep 3
    echo "✅ MCP servers started (check logs/ directory for output)"
}

# Health check for MCP servers
health_check() {
    echo "🏥 Performing health check..."
    
    # Check if MCP server processes are running
    for server in project-management deployment-tools code-analysis; do
        if [ -f "logs/${server}.pid" ]; then
            pid=$(cat "logs/${server}.pid")
            if kill -0 "$pid" 2>/dev/null; then
                echo "  ✅ ${server} MCP server is running (PID: $pid)"
            else
                echo "  ❌ ${server} MCP server is not running"
            fi
        else
            echo "  ❓ ${server} MCP server PID file not found"
        fi
    done
}

# Stop MCP servers
stop_mcp_servers() {
    echo "🛑 Stopping MCP servers..."
    
    for server in project-management deployment-tools code-analysis; do
        if [ -f "logs/${server}.pid" ]; then
            pid=$(cat "logs/${server}.pid")
            if kill -0 "$pid" 2>/dev/null; then
                kill "$pid"
                echo "  Stopped ${server} MCP server (PID: $pid)"
            fi
            rm -f "logs/${server}.pid"
        fi
    done
    
    echo "✅ All MCP servers stopped"
}

# Main execution
case "${1:-setup}" in
    setup)
        check_dependencies
        install_mcp_dependencies
        create_env_template
        validate_config
        echo ""
        echo "🎉 Setup complete!"
        echo ""
        echo "Next steps:"
        echo "1. Copy .env.template to .env and fill in your API credentials"
        echo "2. Run './setup.sh start' to start the MCP servers"
        echo "3. Run 'claude-code workflow list' to see available workflows"
        echo "4. Try the sample project: 'claude-code workflow start feature-development --feature=user-dashboard'"
        ;;
    start)
        start_mcp_servers
        health_check
        ;;
    stop)
        stop_mcp_servers
        ;;
    status)
        health_check
        ;;
    restart)
        stop_mcp_servers
        sleep 2
        start_mcp_servers
        health_check
        ;;
    *)
        echo "Usage: $0 {setup|start|stop|status|restart}"
        echo ""
        echo "Commands:"
        echo "  setup   - Initial setup and dependency installation"
        echo "  start   - Start all MCP servers"
        echo "  stop    - Stop all MCP servers" 
        echo "  status  - Check MCP server health"
        echo "  restart - Restart all MCP servers"
        exit 1
        ;;
esac
