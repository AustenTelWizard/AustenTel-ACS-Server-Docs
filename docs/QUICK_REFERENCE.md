# AustenTel ACS Server - Quick Reference

## 🌐 Active Services on 10.152.0.71

| Port | Service | URL | Purpose |
|------|---------|-----|---------|
| **3210** | ACS Chat Hub | http://10.152.0.71:3210 | Main chat interface (Next.js) |
| **3211** | ACS Voice Hub | http://10.152.0.71:3211 | Voice communication hub |
| **6274** | MCP Inspector | http://10.152.0.71:6274 | MCP debugging web interface |
| **6277** | MCP Proxy | http://10.152.0.71:6277 | MCP communication proxy |

## 🔧 Quick Commands

### Check All Services
```bash
netstat -tlnp | grep -E ':(3210|3211|6274|6277)'
```

### Restart All Services
```bash
# ACS Chat Hub
cd /opt/acs-chat-hub && npm run dev -- --port 3210 &

# ACS Voice Hub  
cd /opt/AustenTel-ACS && node /usr/bin/serve -s build -l 3211 &

# MCP Inspector
HOST=0.0.0.0 PORT=6277 DANGEROUSLY_OMIT_AUTH=true npx @modelcontextprotocol/inspector npx @modelcontextprotocol/server-everything &
```

### Firewall Status
```bash
firewall-cmd --list-ports
# Should show: 3210/tcp 3211/tcp 6274/tcp 6277/tcp
```

## 🚨 Emergency Contacts
- **Server**: 10.152.0.71
- **VPN Required**: Yes
- **Documentation**: PORT_DOCUMENTATION.md
