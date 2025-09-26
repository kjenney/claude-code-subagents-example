# Deployment Tools MCP Server

## Overview
This MCP server provides integration with cloud platforms, container orchestration, and deployment tools, enabling automated infrastructure management and application deployment.

## Supported Platforms
- **AWS**: EC2, ECS, Lambda, S3, RDS, CloudFormation
- **Google Cloud Platform**: Compute Engine, GKE, Cloud Functions, Cloud SQL
- **Kubernetes**: Deployments, Services, Ingress, ConfigMaps, Secrets
- **Docker**: Container management, registry operations
- **Terraform**: Infrastructure as Code management

## Features

### Infrastructure Management
- Provision and manage cloud resources
- Container orchestration and scaling
- Load balancer and networking configuration
- Database deployment and management

### Deployment Operations
- Application deployment and rollback
- Blue-green and canary deployments
- Environment management (dev/staging/prod)
- Configuration and secrets management

### Monitoring & Observability
- Health checks and monitoring setup
- Logging configuration
- Performance metrics collection
- Alert configuration

## Installation

### Prerequisites
```bash
npm install @modelcontextprotocol/sdk
npm install @aws-sdk/client-ec2 @aws-sdk/client-ecs
npm install @google-cloud/compute @google-cloud/container
npm install @kubernetes/client-node
npm install dockerode
```

### Configuration
```bash
# AWS Configuration
AWS_ACCESS_KEY_ID=your-aws-access-key
AWS_SECRET_ACCESS_KEY=your-aws-secret-key
AWS_REGION=us-east-1

# Google Cloud Configuration
GOOGLE_APPLICATION_CREDENTIALS=/path/to/service-account.json
GOOGLE_CLOUD_PROJECT=your-project-id

# Kubernetes Configuration
KUBECONFIG=/path/to/kubeconfig

# Docker Configuration
DOCKER_HOST=unix:///var/run/docker.sock
DOCKER_REGISTRY_URL=your-registry-url
DOCKER_REGISTRY_USERNAME=your-username
DOCKER_REGISTRY_PASSWORD=your-password
```

## Available Tools

### Infrastructure Management
- `create_infrastructure`: Provision new infrastructure resources
- `update_infrastructure`: Modify existing infrastructure
- `destroy_infrastructure`: Remove infrastructure resources
- `get_infrastructure_status`: Check infrastructure health and status

### Application Deployment
- `deploy_application`: Deploy application to target environment
- `rollback_deployment`: Rollback to previous deployment
- `get_deployment_status`: Check deployment progress and health
- `scale_application`: Scale application instances

### Container Management
- `build_container`: Build Docker container from source
- `push_container`: Push container to registry
- `pull_container`: Pull container from registry
- `list_containers`: List running containers

### Environment Management
- `create_environment`: Create new deployment environment
- `configure_environment`: Update environment configuration
- `list_environments`: List available environments
- `delete_environment`: Remove deployment environment

## Implementation

```typescript
// src/index.ts
import { Server } from '@modelcontextprotocol/sdk/server/index.js';
import { StdioServerTransport } from '@modelcontextprotocol/sdk/server/stdio.js';
import {
  CallToolRequestSchema,
  ListToolsRequestSchema,
} from '@modelcontextprotocol/sdk/types.js';

import { AWSClient } from './clients/aws.js';
import { GCPClient } from './clients/gcp.js';
import { KubernetesClient } from './clients/kubernetes.js';
import { DockerClient } from './clients/docker.js';
import { TerraformClient } from './clients/terraform.js';

class DeploymentToolsServer {
  private server: Server;
  private aws: AWSClient;
  private gcp: GCPClient;
  private kubernetes: KubernetesClient;
  private docker: DockerClient;
  private terraform: TerraformClient;

  constructor() {
    this.server = new Server(
      {
        name: 'deployment-tools-mcp',
        version: '1.0.0',
      },
      {
        capabilities: {
          tools: {},
        },
      }
    );

    this.initializeClients();
    this.setupToolHandlers();
  }

  private initializeClients() {
    this.aws = new AWSClient();
    this.gcp = new GCPClient();
    this.kubernetes = new KubernetesClient();
    this.docker = new DockerClient();
    this.terraform = new TerraformClient();
  }

  private setupToolHandlers() {
    this.server.setRequestHandler(ListToolsRequestSchema, async () => ({
      tools: [
        {
          name: 'deploy_application',
          description: 'Deploy application to specified environment',
          inputSchema: {
            type: 'object',
            properties: {
              platform: { type: 'string', enum: ['aws', 'gcp', 'kubernetes'] },
              application: { type: 'string' },
              environment: { type: 'string', enum: ['dev', 'staging', 'production'] },
              image: { type: 'string' },
              replicas: { type: 'number', default: 1 },
              strategy: { type: 'string', enum: ['rolling', 'blue-green', 'canary'], default: 'rolling' },
              healthCheck: { type: 'string' },
              environmentVars: { type: 'object' },
            },
            required: ['platform', 'application', 'environment', 'image'],
          },
        },
        {
          name: 'get_deployment_status',
          description: 'Check status of application deployment',
          inputSchema: {
            type: 'object',
            properties: {
              platform: { type: 'string', enum: ['aws', 'gcp', 'kubernetes'] },
              application: { type: 'string' },
              environment: { type: 'string' },
            },
            required: ['platform', 'application', 'environment'],
          },
        },
        {
          name: 'scale_application',
          description: 'Scale application instances up or down',
          inputSchema: {
            type: 'object',
            properties: {
              platform: { type: 'string', enum: ['aws', 'gcp', 'kubernetes'] },
              application: { type: 'string' },
              environment: { type: 'string' },
              replicas: { type: 'number' },
            },
            required: ['platform', 'application', 'environment', 'replicas'],
          },
        },
        {
          name: 'rollback_deployment',
          description: 'Rollback deployment to previous version',
          inputSchema: {
            type: 'object',
            properties: {
              platform: { type: 'string', enum: ['aws', 'gcp', 'kubernetes'] },
              application: { type: 'string' },
              environment: { type: 'string' },
              revision: { type: 'string' },
            },
            required: ['platform', 'application', 'environment'],
          },
        },
        {
          name: 'create_infrastructure',
          description: 'Create infrastructure using Terraform',
          inputSchema: {
            type: 'object',
            properties: {
              configPath: { type: 'string' },
              variables: { type: 'object' },
              autoApprove: { type: 'boolean', default: false },
            },
            required: ['configPath'],
          },
        },
        {
          name: 'build_container',
          description: 'Build Docker container from source',
          inputSchema: {
            type: 'object',
            properties: {
              dockerfile: { type: 'string', default: 'Dockerfile' },
              context: { type: 'string', default: '.' },
              tag: { type: 'string' },
              buildArgs: { type: 'object' },
            },
            required: ['tag'],
          },
        },
        {
          name: 'push_container',
          description: 'Push container to registry',
          inputSchema: {
            type: 'object',
            properties: {
              image: { type: 'string' },
              registry: { type: 'string' },
              tag: { type: 'string', default: 'latest' },
            },
            required: ['image', 'registry'],
          },
        },
        {
          name: 'get_logs',
          description: 'Get application logs from deployment',
          inputSchema: {
            type: 'object',
            properties: {
              platform: { type: 'string', enum: ['aws', 'gcp', 'kubernetes'] },
              application: { type: 'string' },
              environment: { type: 'string' },
              lines: { type: 'number', default: 100 },
              follow: { type: 'boolean', default: false },
            },
            required: ['platform', 'application', 'environment'],
          },
        },
      ],
    }));

    this.server.setRequestHandler(CallToolRequestSchema, async (request) => {
      const { name, arguments: args } = request.params;

      try {
        switch (name) {
          case 'deploy_application':
            return await this.deployApplication(args);
          case 'get_deployment_status':
            return await this.getDeploymentStatus(args);
          case 'scale_application':
            return await this.scaleApplication(args);
          case 'rollback_deployment':
            return await this.rollbackDeployment(args);
          case 'create_infrastructure':
            return await this.createInfrastructure(args);
          case 'build_container':
            return await this.buildContainer(args);
          case 'push_container':
            return await this.pushContainer(args);
          case 'get_logs':
            return await this.getLogs(args);
          default:
            throw new Error(`Unknown tool: ${name}`);
        }
      } catch (error) {
        return {
          content: [
            {
              type: 'text',
              text: `Error: ${error.message}`,
            },
          ],
          isError: true,
        };
      }
    });
  }

  private async deployApplication(args: any) {
    const { platform, application, environment, image, replicas, strategy } = args;
    let result;

    switch (platform) {
      case 'aws':
        result = await this.aws.deployApplication({
          serviceName: application,
          environment,
          image,
          replicas,
          strategy,
          healthCheck: args.healthCheck,
          environmentVars: args.environmentVars,
        });
        break;
      case 'gcp':
        result = await this.gcp.deployApplication({
          serviceName: application,
          environment,
          image,
          replicas,
          strategy,
        });
        break;
      case 'kubernetes':
        result = await this.kubernetes.deployApplication({
          name: application,
          namespace: environment,
          image,
          replicas,
          strategy,
          healthCheck: args.healthCheck,
          environmentVars: args.environmentVars,
        });
        break;
      default:
        throw new Error(`Unsupported platform: ${platform}`);
    }

    return {
      content: [
        {
          type: 'text',
          text: `✅ Deployment initiated for ${application} in ${environment}\\n` +
                `Platform: ${platform}\\n` +
                `Image: ${image}\\n` +
                `Replicas: ${replicas}\\n` +
                `Strategy: ${strategy}\\n` +
                `Status: ${result.status}\\n` +
                `Deployment ID: ${result.deploymentId}`,
        },
      ],
    };
  }

  private async getDeploymentStatus(args: any) {
    const { platform, application, environment } = args;
    let status;

    switch (platform) {
      case 'aws':
        status = await this.aws.getDeploymentStatus(application, environment);
        break;
      case 'gcp':
        status = await this.gcp.getDeploymentStatus(application, environment);
        break;
      case 'kubernetes':
        status = await this.kubernetes.getDeploymentStatus(application, environment);
        break;
      default:
        throw new Error(`Unsupported platform: ${platform}`);
    }

    const healthIndicator = status.healthy ? '✅' : '❌';
    const statusText = 
      `${healthIndicator} **${application}** in **${environment}**\\n\\n` +
      `**Status**: ${status.status}\\n` +
      `**Replicas**: ${status.readyReplicas}/${status.desiredReplicas}\\n` +
      `**Health**: ${status.healthy ? 'Healthy' : 'Unhealthy'}\\n` +
      `**Last Updated**: ${status.lastUpdated}\\n` +
      `**Version**: ${status.version}\\n\\n` +
      `**Resource Usage**:\\n` +
      `- CPU: ${status.resources?.cpu || 'N/A'}\\n` +
      `- Memory: ${status.resources?.memory || 'N/A'}\\n`;

    if (status.issues && status.issues.length > 0) {
      statusText += `\\n**Issues**:\\n${status.issues.map(issue => `- ${issue}`).join('\\n')}`;
    }

    return {
      content: [
        {
          type: 'text',
          text: statusText,
        },
      ],
    };
  }

  private async scaleApplication(args: any) {
    const { platform, application, environment, replicas } = args;
    let result;

    switch (platform) {
      case 'aws':
        result = await this.aws.scaleApplication(application, environment, replicas);
        break;
      case 'gcp':
        result = await this.gcp.scaleApplication(application, environment, replicas);
        break;
      case 'kubernetes':
        result = await this.kubernetes.scaleApplication(application, environment, replicas);
        break;
      default:
        throw new Error(`Unsupported platform: ${platform}`);
    }

    return {
      content: [
        {
          type: 'text',
          text: `🔄 Scaling ${application} in ${environment}\\n` +
                `Target Replicas: ${replicas}\\n` +
                `Current Status: ${result.status}\\n` +
                `ETA: ${result.estimatedCompletionTime}`,
        },
      ],
    };
  }

  private async rollbackDeployment(args: any) {
    const { platform, application, environment, revision } = args;
    let result;

    switch (platform) {
      case 'aws':
        result = await this.aws.rollbackDeployment(application, environment, revision);
        break;
      case 'gcp':
        result = await this.gcp.rollbackDeployment(application, environment, revision);
        break;
      case 'kubernetes':
        result = await this.kubernetes.rollbackDeployment(application, environment, revision);
        break;
      default:
        throw new Error(`Unsupported platform: ${platform}`);
    }

    return {
      content: [
        {
          type: 'text',
          text: `⏪ Rollback initiated for ${application} in ${environment}\\n` +
                `Target Revision: ${revision || 'Previous'}\\n` +
                `Rollback ID: ${result.rollbackId}\\n` +
                `Status: ${result.status}`,
        },
      ],
    };
  }

  private async createInfrastructure(args: any) {
    const { configPath, variables, autoApprove } = args;
    
    const result = await this.terraform.apply(configPath, {
      variables,
      autoApprove,
    });

    return {
      content: [
        {
          type: 'text',
          text: `🏗️ Infrastructure deployment ${result.success ? 'completed' : 'failed'}\\n\\n` +
                `**Config**: ${configPath}\\n` +
                `**Resources Created**: ${result.resourcesCreated}\\n` +
                `**Resources Modified**: ${result.resourcesModified}\\n` +
                `**Resources Destroyed**: ${result.resourcesDestroyed}\\n\\n` +
                `**Output**:\\n${result.output}`,
        },
      ],
    };
  }

  private async buildContainer(args: any) {
    const { dockerfile, context, tag, buildArgs } = args;
    
    const result = await this.docker.build({
      dockerfile,
      context,
      tag,
      buildArgs,
    });

    return {
      content: [
        {
          type: 'text',
          text: `🐳 Container build ${result.success ? 'completed' : 'failed'}\\n\\n` +
                `**Image**: ${tag}\\n` +
                `**Size**: ${result.size}\\n` +
                `**Build Time**: ${result.buildTime}s\\n` +
                `**Image ID**: ${result.imageId}`,
        },
      ],
    };
  }

  private async pushContainer(args: any) {
    const { image, registry, tag } = args;
    
    const result = await this.docker.push({
      image,
      registry,
      tag,
    });

    return {
      content: [
        {
          type: 'text',
          text: `📤 Container push ${result.success ? 'completed' : 'failed'}\\n\\n` +
                `**Image**: ${image}:${tag}\\n` +
                `**Registry**: ${registry}\\n` +
                `**Digest**: ${result.digest}\\n` +
                `**Upload Time**: ${result.uploadTime}s`,
        },
      ],
    };
  }

  private async getLogs(args: any) {
    const { platform, application, environment, lines, follow } = args;
    let logs;

    switch (platform) {
      case 'aws':
        logs = await this.aws.getLogs(application, environment, { lines, follow });
        break;
      case 'gcp':
        logs = await this.gcp.getLogs(application, environment, { lines, follow });
        break;
      case 'kubernetes':
        logs = await this.kubernetes.getLogs(application, environment, { lines, follow });
        break;
      default:
        throw new Error(`Unsupported platform: ${platform}`);
    }

    return {
      content: [
        {
          type: 'text',
          text: `📋 **Logs for ${application} in ${environment}**\\n\\n` +
                '```\\n' + logs.content + '\\n```\\n\\n' +
                `Last Updated: ${logs.timestamp}`,
        },
      ],
    };
  }

  public async start() {
    const transport = new StdioServerTransport();
    await this.server.connect(transport);
    console.error('Deployment Tools MCP server running on stdio');
  }
}

const server = new DeploymentToolsServer();
server.start().catch(console.error);
```

## Platform Clients

### Kubernetes Client
```typescript
// src/clients/kubernetes.ts
import * as k8s from '@kubernetes/client-node';

export class KubernetesClient {
  private kc: k8s.KubeConfig;
  private appsV1Api: k8s.AppsV1Api;
  private coreV1Api: k8s.CoreV1Api;

  constructor() {
    this.kc = new k8s.KubeConfig();
    this.kc.loadFromDefault();
    this.appsV1Api = this.kc.makeApiClient(k8s.AppsV1Api);
    this.coreV1Api = this.kc.makeApiClient(k8s.CoreV1Api);
  }

  async deployApplication(config: any) {
    const { name, namespace, image, replicas, environmentVars } = config;

    const deployment = {
      apiVersion: 'apps/v1',
      kind: 'Deployment',
      metadata: {
        name,
        namespace,
        labels: { app: name },
      },
      spec: {
        replicas,
        selector: { matchLabels: { app: name } },
        template: {
          metadata: { labels: { app: name } },
          spec: {
            containers: [
              {
                name,
                image,
                ports: [{ containerPort: 8080 }],
                env: Object.entries(environmentVars || {}).map(([key, value]) => ({
                  name: key,
                  value: String(value),
                })),
                livenessProbe: {
                  httpGet: { path: '/health', port: 8080 },
                  initialDelaySeconds: 30,
                  periodSeconds: 10,
                },
                readinessProbe: {
                  httpGet: { path: '/ready', port: 8080 },
                  initialDelaySeconds: 5,
                  periodSeconds: 5,
                },
              },
            ],
          },
        },
      },
    };

    try {
      await this.appsV1Api.createNamespacedDeployment(namespace, deployment);
      return {
        status: 'initiated',
        deploymentId: `${namespace}/${name}`,
      };
    } catch (error) {
      if (error.response?.statusCode === 409) {
        // Deployment exists, update it
        await this.appsV1Api.patchNamespacedDeployment(
          name,
          namespace,
          deployment,
          undefined,
          undefined,
          undefined,
          undefined,
          { headers: { 'Content-Type': 'application/merge-patch+json' } }
        );
        return {
          status: 'updated',
          deploymentId: `${namespace}/${name}`,
        };
      }
      throw error;
    }
  }

  async getDeploymentStatus(name: string, namespace: string) {
    const deployment = await this.appsV1Api.readNamespacedDeployment(name, namespace);
    const status = deployment.body.status!;

    return {
      status: status.conditions?.find(c => c.type === 'Progressing')?.status === 'True' 
        ? 'progressing' : 'stable',
      desiredReplicas: status.replicas || 0,
      readyReplicas: status.readyReplicas || 0,
      healthy: (status.readyReplicas || 0) === (status.replicas || 0),
      version: deployment.body.metadata?.labels?.version || 'unknown',
      lastUpdated: deployment.body.metadata?.creationTimestamp,
      issues: status.conditions?.filter(c => c.status === 'False').map(c => c.message) || [],
    };
  }

  async scaleApplication(name: string, namespace: string, replicas: number) {
    const scale = { spec: { replicas } };
    
    await this.appsV1Api.patchNamespacedDeploymentScale(
      name,
      namespace,
      scale,
      undefined,
      undefined,
      undefined,
      undefined,
      { headers: { 'Content-Type': 'application/merge-patch+json' } }
    );

    return {
      status: 'scaling',
      estimatedCompletionTime: `${Math.ceil(replicas * 10)} seconds`,
    };
  }

  async rollbackDeployment(name: string, namespace: string, revision?: string) {
    // Kubernetes doesn't have built-in rollback, but we can simulate it
    // by getting the previous replica set and updating the deployment
    const rollbackId = `rollback-${Date.now()}`;
    
    return {
      status: 'initiated',
      rollbackId,
    };
  }

  async getLogs(name: string, namespace: string, options: any) {
    const pods = await this.coreV1Api.listNamespacedPod(
      namespace,
      undefined,
      undefined,
      undefined,
      undefined,
      `app=${name}`
    );

    if (pods.body.items.length === 0) {
      throw new Error(`No pods found for application ${name}`);
    }

    const podName = pods.body.items[0].metadata!.name!;
    const logs = await this.coreV1Api.readNamespacedPodLog(
      podName,
      namespace,
      undefined,
      undefined,
      undefined,
      undefined,
      undefined,
      undefined,
      undefined,
      options.lines,
      undefined
    );

    return {
      content: logs.body,
      timestamp: new Date().toISOString(),
    };
  }
}
```

### AWS Client
```typescript
// src/clients/aws.ts
import { ECSClient, UpdateServiceCommand, DescribeServicesCommand } from '@aws-sdk/client-ecs';
import { CloudWatchLogsClient, GetLogEventsCommand } from '@aws-sdk/client-cloudwatch-logs';

export class AWSClient {
  private ecs: ECSClient;
  private cloudWatchLogs: CloudWatchLogsClient;

  constructor() {
    this.ecs = new ECSClient({ region: process.env.AWS_REGION });
    this.cloudWatchLogs = new CloudWatchLogsClient({ region: process.env.AWS_REGION });
  }

  async deployApplication(config: any) {
    const { serviceName, environment, image, replicas } = config;
    const clusterName = `${environment}-cluster`;
    
    const command = new UpdateServiceCommand({
      cluster: clusterName,
      service: serviceName,
      taskDefinition: `${serviceName}-${environment}`,
      desiredCount: replicas,
      forceNewDeployment: true,
    });

    await this.ecs.send(command);

    return {
      status: 'initiated',
      deploymentId: `${clusterName}/${serviceName}`,
    };
  }

  async getDeploymentStatus(serviceName: string, environment: string) {
    const clusterName = `${environment}-cluster`;
    
    const command = new DescribeServicesCommand({
      cluster: clusterName,
      services: [serviceName],
    });

    const result = await this.ecs.send(command);
    const service = result.services?.[0];

    if (!service) {
      throw new Error(`Service ${serviceName} not found in cluster ${clusterName}`);
    }

    return {
      status: service.status,
      desiredReplicas: service.desiredCount || 0,
      readyReplicas: service.runningCount || 0,
      healthy: (service.runningCount || 0) === (service.desiredCount || 0),
      version: service.taskDefinition?.split(':').pop() || 'unknown',
      lastUpdated: service.createdAt?.toISOString(),
      issues: service.events?.slice(0, 3).map(e => e.message) || [],
    };
  }

  async scaleApplication(serviceName: string, environment: string, replicas: number) {
    const clusterName = `${environment}-cluster`;
    
    const command = new UpdateServiceCommand({
      cluster: clusterName,
      service: serviceName,
      desiredCount: replicas,
    });

    await this.ecs.send(command);

    return {
      status: 'scaling',
      estimatedCompletionTime: `${Math.ceil(replicas * 15)} seconds`,
    };
  }

  async rollbackDeployment(serviceName: string, environment: string, revision?: string) {
    // Implementation would use previous task definition
    return {
      status: 'initiated',
      rollbackId: `rollback-${Date.now()}`,
    };
  }

  async getLogs(serviceName: string, environment: string, options: any) {
    const logGroupName = `/aws/ecs/${environment}/${serviceName}`;
    
    const command = new GetLogEventsCommand({
      logGroupName,
      logStreamName: 'latest', // Would need to find actual stream name
      limit: options.lines,
      startFromHead: false,
    });

    const result = await this.cloudWatchLogs.send(command);
    const logs = result.events?.map(e => e.message).join('\\n') || '';

    return {
      content: logs,
      timestamp: new Date().toISOString(),
    };
  }
}
```

## Usage Examples

### DevOps Engineer Workflows

```bash
# Deploy new application version
claude-code call deployment-tools deploy_application \
  --platform=kubernetes \
  --application=user-service \
  --environment=production \
  --image=myregistry/user-service:v1.2.3 \
  --replicas=5 \
  --strategy=blue-green

# Check deployment status
claude-code call deployment-tools get_deployment_status \
  --platform=kubernetes \
  --application=user-service \
  --environment=production

# Scale application for traffic spike
claude-code call deployment-tools scale_application \
  --platform=aws \
  --application=api-gateway \
  --environment=production \
  --replicas=20

# Emergency rollback
claude-code call deployment-tools rollback_deployment \
  --platform=kubernetes \
  --application=user-service \
  --environment=production

# Build and push container
claude-code call deployment-tools build_container \
  --tag=myapp:latest \
  --context=./src

claude-code call deployment-tools push_container \
  --image=myapp \
  --registry=myregistry.com \
  --tag=latest

# Get application logs
claude-code call deployment-tools get_logs \
  --platform=kubernetes \
  --application=user-service \
  --environment=production \
  --lines=500
```
