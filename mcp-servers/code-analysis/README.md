# Code Analysis MCP Server

## Overview
This MCP server provides comprehensive code analysis capabilities including static analysis, security scanning, performance profiling, and code quality metrics.

## Supported Tools
- **ESLint**: JavaScript/TypeScript linting and code quality
- **SonarQube**: Comprehensive code quality and security analysis
- **Snyk**: Dependency vulnerability scanning
- **Lighthouse**: Web performance and accessibility auditing
- **Jest**: Test coverage analysis

## Features

### Static Analysis
- Code quality metrics (complexity, maintainability)
- Style and formatting analysis
- Best practices enforcement

### Security Analysis
- Vulnerability detection in dependencies
- Security hotspot identification
- SAST (Static Application Security Testing)

### Performance Analysis
- Bundle size analysis
- Performance bottleneck detection
- Load time optimization recommendations

### Test Analysis
- Code coverage reporting
- Test quality assessment

## Installation

### Prerequisites
```bash
npm install @modelcontextprotocol/sdk
npm install eslint sonarjs snyk
npm install lighthouse @jest/core
npm install webpack-bundle-analyzer
```

### Configuration
```bash
# SonarQube Configuration
SONAR_HOST_URL=https://sonarcloud.io
SONAR_TOKEN=your-sonar-token

# Snyk Configuration
SNYK_TOKEN=your-snyk-token
```

## Available Tools

### Code Quality Analysis
- `analyze_code_quality`: Comprehensive code quality analysis
- `lint_code`: Run linting analysis on code files

### Security Analysis
- `scan_vulnerabilities`: Scan for security vulnerabilities
- `check_dependencies`: Analyze dependency security

### Performance Analysis
- `lighthouse_audit`: Lighthouse performance audit
- `bundle_analysis`: JavaScript bundle size analysis

### Test Analysis
- `coverage_report`: Generate test coverage report

## Usage Examples

### UI Developer Workflows
```bash
# Analyze frontend code quality
claude-code call code-analysis analyze_code_quality \
  --path=./src \
  --language=typescript \
  --severity=warning

# Run Lighthouse audit
claude-code call code-analysis lighthouse_audit \
  --url=http://localhost:3000 \
  --categories=["performance","accessibility"] \
  --device=mobile

# Analyze bundle size
claude-code call code-analysis bundle_analysis \
  --bundlePath=./dist \
  --showDetails=true
```

### DevOps Engineer Workflows
```bash
# Security vulnerability scan
claude-code call code-analysis scan_vulnerabilities \
  --path=. \
  --scanType=all \
  --severity=high

# Test coverage analysis
claude-code call code-analysis coverage_report \
  --path=. \
  --threshold=80
```
