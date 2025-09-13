# AustenTel ACS Server Port Documentation

## Server: 10.152.0.71

This document provides comprehensive information about all active ports and services running on the AustenTel ACS server.

---

## 🌐 Active Ports Overview

| Port | Service | Status | Protocol | Access | Description |
|------|---------|--------|----------|--------|-------------|
| **3210** | ACS Chat Hub | ✅ Active | HTTP/HTTPS | VPN | Next.js React chat application |
| **3211** | ACS Voice Hub | ✅ Active | HTTP/HTTPS | VPN | AustenTel ACS VoiceHub Pro web interface |
| **6274** | MCP Inspector Web | ✅ Active | HTTP/HTTPS | VPN | MCP Inspector web interface |
| **6277** | MCP Inspector Proxy | ✅ Active | HTTP/HTTPS | VPN | MCP Inspector proxy server |

---

## 📋 Detailed Service Information

### Port 3210 - ACS Chat Hub
- **Service**: Next.js React Application
- **Process**: `next-server (v15.2.4)`
- **Location**: `/opt/acs-chat-hub/`
- **Command**: `node /opt/acs-chat-hub/node_modules/.bin/next dev --port 3210`
- **Description**: Main chat interface for AustenTel ACS system
- **Access**: `http://10.152.0.71:3210`
- **Status**: ✅ Running since Sep 10
- **Firewall**: ✅ Open (3210/tcp)

### Port 3211 - ACS Voice Hub Pro
- **Service**: AustenTel ACS VoiceHub Pro
- **Process**: `node /usr/bin/serve`
- **Location**: `/opt/AustenTel-ACS/`
- **Description**: Voice communication hub and management interface
- **Package**: `austentel-acs-app-service v1.0.0`
- **Access**: `http://10.152.0.71:3211`
- **Status**: ✅ Running since Sep 5
- **Firewall**: ✅ Open (3211/tcp)
- **Note**: Originally designed to run in Docker but currently using Node.js serve

### Port 6274 - MCP Inspector Web Interface
- **Service**: MCP Inspector Client
- **Process**: `/usr/bin/node /usr/lib/node_modules/@modelcontextprotocol/inspector/client/bin/client.js`
- **Description**: Web interface for debugging and testing MCP servers
- **Access**: `http://10.152.0.71:6274`
- **Status**: ✅ Running (started today)
- **Firewall**: ✅ Open (6274/tcp)
- **Purpose**: Debug MCP server issues and test tool execution

### Port 6277 - MCP Inspector Proxy Server
- **Service**: MCP Inspector Proxy
- **Process**: `/usr/bin/node /usr/lib/node_modules/@modelcontextprotocol/inspector/server/build/index.js`
- **Description**: Proxy server that handles MCP communication
- **Access**: `http://10.152.0.71:6277`
- **Status**: ✅ Running (started today)
- **Firewall**: ✅ Open (6277/tcp)
- **Purpose**: Handles MCP protocol communication between web interface and MCP servers

---

## 🔧 Service Management

### Starting Services

#### ACS Chat Hub (Port 3210)
```bash
cd /opt/acs-chat-hub
npm run dev -- --port 3210
```

#### ACS Voice Hub (Port 3211)
```bash
cd /opt/AustenTel-ACS
./start-voicehub.sh
# OR manually:
node /usr/bin/serve -s build -l 3211
```

#### MCP Inspector (Ports 6274 & 6277)
```bash
HOST=0.0.0.0 PORT=6277 DANGEROUSLY_OMIT_AUTH=true npx @modelcontextprotocol/inspector npx @modelcontextprotocol/server-everything
```

### Stopping Services

#### Stop All Services
```bash
# Stop ACS Chat Hub
pkill -f "next dev --port 3210"

# Stop ACS Voice Hub
pkill -f "serve.*3211"

# Stop MCP Inspector
pkill -f inspector
```

---

## 🔥 Firewall Configuration

### Current Open Ports
```bash
firewall-cmd --list-ports
# Output: 3210/tcp 3211/tcp 6274/tcp 6277/tcp
```

### Adding New Ports
```bash
firewall-cmd --add-port=PORT/tcp --permanent
firewall-cmd --reload
```

### Removing Ports
```bash
firewall-cmd --remove-port=PORT/tcp --permanent
firewall-cmd --reload
```

---

## 📊 Service Health Checks

### Check Service Status
```bash
# Check all active ports
netstat -tlnp | grep -E ':(3210|3211|6274|6277)'

# Check specific service
curl -I http://localhost:PORT
```

### Service Logs
```bash
# ACS Chat Hub logs
tail -f /opt/acs-chat-hub/logs/*

# ACS Voice Hub logs
tail -f /opt/AustenTel-ACS/logs/*

# MCP Inspector logs
journalctl -f -u mcp-inspector
```

---

## 🚨 Troubleshooting

### Common Issues

#### Port Already in Use
```bash
# Find process using port
lsof -i :PORT

# Kill process
kill -9 PID
```

#### Service Not Accessible
1. Check firewall: `firewall-cmd --list-ports`
2. Check service status: `netstat -tlnp | grep PORT`
3. Check service logs for errors
4. Verify VPN connection to 10.152.0.71

#### MCP Inspector Issues
- Ensure both ports 6274 and 6277 are running
- Check authentication: `DANGEROUSLY_OMIT_AUTH=true`
- Verify MCP server is running: `npx @modelcontextprotocol/server-everything`

---

## 📝 Service Dependencies

### ACS Chat Hub (3210)
- **Depends on**: Node.js, Next.js, React
- **Database**: SQLite (local)
- **External**: MCP server on 10.152.0.70:8083

### ACS Voice Hub (3211)
- **Depends on**: Node.js, React, Express
- **External**: FreeSWITCH integration
- **Database**: PostgreSQL (if configured)

### MCP Inspector (6274/6277)
- **Depends on**: Node.js, MCP SDK
- **External**: MCP servers for testing
- **Purpose**: Development and debugging tool

---

## 🔄 Service Updates

### Updating ACS Chat Hub
```bash
cd /opt/acs-chat-hub
git pull origin main
npm install
npm run build
# Restart service
```

### Updating ACS Voice Hub
```bash
cd /opt/AustenTel-ACS
git pull origin main
npm install
npm run build
# Restart service
```

### Updating MCP Inspector
```bash
npm update -g @modelcontextprotocol/inspector
# Restart service
```

---

## 📞 Support Information

- **Server**: 10.152.0.71
- **VPN Required**: Yes
- **Access Method**: HTTP/HTTPS via VPN
- **Documentation**: This file
- **Last Updated**: September 13, 2025

---

*This documentation is maintained automatically and should be updated whenever services are modified or new ports are added.*
