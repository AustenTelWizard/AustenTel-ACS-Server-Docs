# Service Management Documentation

## ���� Service Management Overview

This document provides comprehensive guidance for managing AustenTel ACS server services, including starting, stopping, monitoring, and troubleshooting.

## ���� Service Inventory

### Active Services
| Service | Port | Status | Process ID | Started |
|---------|------|--------|------------|---------|
| ACS Chat Hub | 3210 | ��� Running | 233123 | Sep 10 |
| ACS Voice Hub | 3211 | ��� Running | 94750 | Sep 5 |
| MCP Inspector Web | 6274 | ��� Running | 254214 | Today |
| MCP Inspector Proxy | 6277 | ��� Running | 254176 | Today |

## ���� Starting Services

### ACS Chat Hub (Port 3210)
`ash
# Navigate to service directory
cd /opt/acs-chat-hub

# Start development server
npm run dev -- --port 3210

# Start production server
npm run build
npm start -- --port 3210

# Start with PM2
pm2 start ecosystem.config.js --only acs-chat-service
`

### ACS Voice Hub (Port 3211)
`ash
# Navigate to service directory
cd /opt/AustenTel-ACS

# Start with Node.js serve
node /usr/bin/serve -s build -l 3211

# Start with Docker (preferred)
./start-voicehub.sh

# Start with PM2
pm2 start ecosystem.config.js --only acs-voice-agent
`

### MCP Inspector (Ports 6274 & 6277)
`ash
# Start MCP Inspector
HOST=0.0.0.0 PORT=6277 DANGEROUSLY_OMIT_AUTH=true npx @modelcontextprotocol/inspector npx @modelcontextprotocol/server-everything

# Start with custom MCP server
HOST=0.0.0.0 PORT=6277 DANGEROUSLY_OMIT_AUTH=true npx @modelcontextprotocol/inspector node /path/to/your/mcp-server.js
`

## ���� Stopping Services

### Stop All Services
`ash
# Stop ACS Chat Hub
pkill -f \ next dev --port 3210\

# Stop ACS Voice Hub
pkill -f \serve.*3211\

# Stop MCP Inspector
pkill -f inspector

# Stop all PM2 services
pm2 stop all
`

### Stop Individual Services
`ash
# Stop specific service by port
lsof -ti:3210 | xargs kill -9

# Stop specific service by name
pm2 stop acs-chat-service

# Stop specific process
kill -9 <PID>
`

## ���� Restarting Services

### Restart All Services
`ash
# Restart all PM2 services
pm2 restart all

# Restart with zero downtime
pm2 reload all

# Restart specific service
pm2 restart acs-chat-service
`

### Graceful Restart
`ash
# Graceful restart (zero downtime)
pm2 reload ecosystem.config.js

# Restart with delay
pm2 restart ecosystem.config.js --update-env
`

## ���� Monitoring Services

### Service Status Checks
`ash
# Check all active ports
netstat -tlnp | grep -E ':(3210|3211|6274|6277)'

# Check specific service
curl -I http://localhost:3210

# Check service health
pm2 status

# Monitor resources
pm2 monit
`

### Log Monitoring
`ash
# View all logs
pm2 logs

# View specific service logs
pm2 logs acs-chat-service

# View error logs only
pm2 logs --err

# View real-time logs
pm2 logs --lines 100 -f
`

### Performance Monitoring
`ash
# CPU and memory usage
pm2 monit

# Process information
pm2 show acs-chat-service

# System resource usage
htop
`

## ���� Service Configuration

### Environment Variables
`ash
# ACS Chat Hub
export PORT=3210
export NODE_ENV=production
export MCP_SERVER_URL=http://10.152.0.70:8083

# ACS Voice Hub
export PORT=3211
export NODE_ENV=production

# MCP Inspector
export HOST=0.0.0.0
export PORT=6277
export CLIENT_PORT=6274
export DANGEROUSLY_OMIT_AUTH=true
`

### Configuration Files
- **ACS Chat Hub**: /opt/acs-chat-hub/ecosystem.config.js
- **ACS Voice Hub**: /opt/AustenTel-ACS/package.json
- **MCP Inspector**: Environment variables

## ������ Troubleshooting

### Common Issues

#### Service Won't Start
`ash
# Check port availability
netstat -tlnp | grep <port>

# Check process conflicts
ps aux | grep <service-name>

# Check error logs
pm2 logs <service-name> --err

# Check system resources
free -h
df -h
`

#### Service Not Accessible
`ash
# Check firewall
firewall-cmd --list-ports

# Check service status
curl -I http://localhost:<port>

# Check network connectivity
ping 10.152.0.71

# Check VPN connection
ip route show
`

#### High Resource Usage
`ash
# Check memory usage
pm2 monit

# Check CPU usage
top

# Check disk usage
df -h

# Restart service
pm2 restart <service-name>
`

#### Service Crashes
`ash
# Check crash logs
pm2 logs <service-name> --err

# Check system logs
journalctl -f

# Check for memory leaks
pm2 logs <service-name> --lines 1000

# Restart service
pm2 restart <service-name>
`

### Debug Mode
`ash
# Start service in debug mode
pm2 start <service-name> --node-args=\--inspect\

# Start with verbose logging
pm2 start <service-name> --log-type json

# Start with custom environment
pm2 start <service-name> --env production
`

## ���� Service Updates

### Updating Services
`ash
# Update ACS Chat Hub
cd /opt/acs-chat-hub
git pull origin main
npm install
npm run build
pm2 restart acs-chat-service

# Update ACS Voice Hub
cd /opt/AustenTel-ACS
git pull origin main
npm install
npm run build
pm2 restart acs-voice-agent

# Update MCP Inspector
npm update -g @modelcontextprotocol/inspector
pm2 restart mcp-inspector
`

### Rolling Updates
`ash
# Rolling update with zero downtime
pm2 reload ecosystem.config.js

# Update with environment changes
pm2 restart ecosystem.config.js --update-env
`

## ���� Service Logs

### Log Locations
- **PM2 Logs**: ~/.pm2/logs/
- **Application Logs**: Service-specific directories
- **System Logs**: /var/log/
- **Nginx Logs**: /var/log/nginx/

### Log Management
`ash
# View recent logs
pm2 logs --lines 100

# Clear logs
pm2 flush

# Log rotation
pm2 install pm2-logrotate

# Archive logs
tar -czf logs-\20250913.tar.gz ~/.pm2/logs/
`

## ���� Security Considerations

### Service Security
- Run services with minimal privileges
- Use environment variables for sensitive data
- Enable authentication where possible
- Monitor service access logs
- Regular security updates

### Network Security
- VPN-only access
- Firewall protection
- Service isolation
- SSL/TLS encryption
- Access monitoring

## ���� Health Checks

### Automated Health Checks
`ash
#!/bin/bash
# Health check script

# Check ACS Chat Hub
curl -f http://localhost:3210/health || echo \ACS Chat Hub down\

# Check ACS Voice Hub
curl -f http://localhost:3211/health || echo \ACS Voice Hub down\

# Check MCP Inspector
curl -f http://localhost:6274/health || echo \MCP Inspector down\

# Check PM2 status
pm2 status | grep -v online && echo \PM2 services down\
`

## ���� Maintenance Procedures

### Daily Maintenance
1. Check service status
2. Review error logs
3. Monitor resource usage
4. Verify service accessibility
5. Check backup status

### Weekly Maintenance
1. Update service dependencies
2. Review security logs
3. Clean up old logs
4. Check disk space
5. Review performance metrics

### Monthly Maintenance
1. Security updates
2. Service configuration review
3. Backup verification
4. Performance optimization
5. Documentation updates

---

*This documentation is maintained automatically and should be updated whenever service configurations change.*
