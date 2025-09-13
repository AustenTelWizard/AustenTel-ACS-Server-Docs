# PM2 Configuration Documentation

## ���� PM2 Process Management

This document outlines the PM2 configuration for AustenTel ACS server services.

## ���� Current PM2 Status

### Active Processes
`ash
pm2 list
`

### Service Configuration
`ash
pm2 show <service-name>
`

## ���� PM2 Ecosystem Configuration

### Main Ecosystem File
**Location**: /opt/acs-chat-hub/ecosystem.config.js

`javascript
module.exports = {
  apps: [
    {
      name: 'acs-chat-service',
      script: './services/chat/index.js',
      instances: 4,
      exec_mode: 'cluster',
      env: {
        AI_SDK_PROVIDERS: 'anthropic,openai',
        MCP_SERVER_URL: 'http://10.152.0.70:8083',
        KAFKA_BROKERS: '10.152.0.71:9092',
        CLAUDE_API_KEY: process.env.CLAUDE_API_KEY,
        OPENAI_API_KEY: process.env.OPENAI_API_KEY,
      }
    },
    {
      name: 'acs-mcp-server',
      script: './services/mcp/server.js',
      instances: 2,
      env: {
        MCP_PORT: 3000,
        TOOLS_PATH: './tools',
        CLAUDE_API_KEY: process.env.CLAUDE_API_KEY,
        OPENAI_API_KEY: process.env.OPENAI_API_KEY,
      }
    },
    {
      name: 'acs-agent-orchestrator',
      script: './services/agents/orchestrator.js',
      instances: 2,
      env: {
        AGENT_REGISTRY: './agents/registry.json',
        MCP_SERVER_URL: 'http://10.152.0.70:8083',
        KAFKA_BROKERS: '10.152.0.71:9092',
        CLAUDE_API_KEY: process.env.CLAUDE_API_KEY,
        OPENAI_API_KEY: process.env.OPENAI_API_KEY,
      }
    },
    {
      name: 'acs-kafka-bridge',
      script: './services/kafka/bridge.js',
      instances: 1,
      env: {
        KAFKA_CLIENT_ID: 'acs-bridge',
        KAFKA_BROKERS: '10.152.0.71:9092',
      }
    },
    // AI-powered agents
    {
      name: 'acs-infrastructure-agent',
      script: './agents/infrastructure/ai-enhanced-index.js',
      instances: 1,
      env: {
        MCP_SERVER_URL: 'http://10.152.0.70:8083',
        KAFKA_BROKERS: '10.152.0.71:9092',
        CLAUDE_API_KEY: process.env.CLAUDE_API_KEY,
        OPENAI_API_KEY: process.env.OPENAI_API_KEY,
        PORT: 3004
      }
    },
    {
      name: 'acs-voice-agent',
      script: './agents/voice/ai-enhanced-index.js',
      instances: 1,
      env: {
        MCP_SERVER_URL: 'http://10.152.0.70:8083',
        KAFKA_BROKERS: '10.152.0.71:9092',
        CLAUDE_API_KEY: process.env.CLAUDE_API_KEY,
        OPENAI_API_KEY: process.env.OPENAI_API_KEY,
        PORT: 3002
      }
    },
    {
      name: 'acs-manager-agent',
      script: './agents/manager/ai-enhanced-index.js',
      instances: 1,
      env: {
        MCP_SERVER_URL: 'http://10.152.0.70:8083',
        KAFKA_BROKERS: '10.152.0.71:9092',
        CLAUDE_API_KEY: process.env.CLAUDE_API_KEY,
        OPENAI_API_KEY: process.env.OPENAI_API_KEY,
        PORT: 3001
      }
    }
  ]
};
`

## ���� Service Descriptions

### ACS Chat Service
- **Purpose**: Main chat interface with AI SDK integration
- **Instances**: 4 (cluster mode)
- **Port**: Dynamic allocation
- **Dependencies**: MCP Server, Kafka, AI SDK

### ACS MCP Server
- **Purpose**: FastMCP server with AI SDK integration
- **Instances**: 2
- **Port**: 3000
- **Dependencies**: AI SDK, Tool registry

### ACS Agent Orchestrator
- **Purpose**: SME agent routing and coordination
- **Instances**: 2
- **Port**: 3003
- **Dependencies**: Agent registry, MCP Server, Kafka

### ACS Kafka Bridge
- **Purpose**: Kafka event subscription and publishing
- **Instances**: 1
- **Port**: 3005
- **Dependencies**: Kafka brokers

### AI-Powered Agents
- **ACS Infrastructure Agent**: VM, firewall, network management
- **ACS Voice Agent**: FreeSWITCH, SIP, IVR management
- **ACS Manager Agent**: System orchestration and coordination

## ���� PM2 Commands

### Basic Operations
`ash
# Start all services
pm2 start ecosystem.config.js

# Stop all services
pm2 stop ecosystem.config.js

# Restart all services
pm2 restart ecosystem.config.js

# Reload all services (zero-downtime)
pm2 reload ecosystem.config.js

# Delete all services
pm2 delete ecosystem.config.js
`

### Individual Service Management
`ash
# Start specific service
pm2 start acs-chat-service

# Stop specific service
pm2 stop acs-chat-service

# Restart specific service
pm2 restart acs-chat-service

# Show service details
pm2 show acs-chat-service

# View service logs
pm2 logs acs-chat-service
`

### Monitoring Commands
`ash
# List all processes
pm2 list

# Monitor processes
pm2 monit

# View logs
pm2 logs

# View specific service logs
pm2 logs acs-chat-service

# Clear logs
pm2 flush
`

### Advanced Operations
`ash
# Save current process list
pm2 save

# Resurrect saved processes
pm2 resurrect

# Update PM2
pm2 update

# Generate startup script
pm2 startup

# Uninstall startup script
pm2 unstartup
`

## ���� Monitoring and Logging

### Log Locations
- **PM2 Logs**: ~/.pm2/logs/
- **Application Logs**: Service-specific directories
- **System Logs**: /var/log/

### Log Management
`ash
# View real-time logs
pm2 logs --lines 100

# View error logs only
pm2 logs --err

# View output logs only
pm2 logs --out

# Log rotation
pm2 install pm2-logrotate
`

### Performance Monitoring
`ash
# CPU and memory usage
pm2 monit

# Process information
pm2 show <service-name>

# System information
pm2 info
`

## ���� Auto-Start Configuration

### Enable PM2 Startup
`ash
# Generate startup script
pm2 startup

# Save current process list
pm2 save
`

### Disable PM2 Startup
`ash
# Remove startup script
pm2 unstartup
`

## ���� Troubleshooting

### Common Issues

#### Service Won't Start
`ash
# Check service status
pm2 status

# View error logs
pm2 logs <service-name> --err

# Check port availability
netstat -tlnp | grep <port>
`

#### High Memory Usage
`ash
# Monitor memory usage
pm2 monit

# Restart service
pm2 restart <service-name>

# Check for memory leaks
pm2 logs <service-name> --lines 1000
`

#### Service Crashes
`ash
# Check crash logs
pm2 logs <service-name> --err

# Restart service
pm2 restart <service-name>

# Check system resources
pm2 monit
`

### Debug Mode
`ash
# Start service in debug mode
pm2 start <service-name> --node-args= --inspect

# View debug information
pm2 logs <service-name>
`

## ���� Environment Variables

### Required Environment Variables
`ash
# AI SDK Configuration
CLAUDE_API_KEY=your_claude_api_key
OPENAI_API_KEY=your_openai_api_key

# MCP Server Configuration
MCP_SERVER_URL=http://10.152.0.70:8083

# Kafka Configuration
KAFKA_BROKERS=10.152.0.71:9092
KAFKA_CLIENT_ID=acs-bridge

# Service Ports
PORT=3000  # Service-specific ports
`

### Environment File
**Location**: /opt/acs-chat-hub/.env

`ash
# Copy environment template
cp .env.example .env

# Edit environment variables
nano .env
`

## ���� Maintenance

### Regular Maintenance Tasks
1. **Log Rotation**: Ensure logs don't fill disk
2. **Memory Monitoring**: Check for memory leaks
3. **Service Health**: Monitor service status
4. **Resource Usage**: Track CPU and memory usage
5. **Security Updates**: Keep PM2 and services updated

### Backup Procedures
`ash
# Backup PM2 configuration
cp ecosystem.config.js /backup/

# Backup environment variables
cp .env /backup/

# Backup service logs
tar -czf /backup/pm2-logs-20250913.tar.gz ~/.pm2/logs/
`

---

*This documentation is maintained automatically and should be updated whenever PM2 configuration changes.*
