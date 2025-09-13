#!/bin/bash

# AustenTel ACS - Start All Services Script
echo \ Starting AustenTel ACS Services...\

# Start ACS Chat Hub (Port 3210)
echo \Starting ACS Chat Hub on port 3210...\
cd /opt/acs-chat-hub && npm run dev -- --port 3210 &

# Start ACS Voice Hub (Port 3211)
echo \Starting ACS Voice Hub on port 3211...\
cd /opt/AustenTel-ACS && node /usr/bin/serve -s build -l 3211 &

# Start MCP Inspector (Ports 6274 and 6277)
echo \Starting MCP Inspector on ports 6274 and 6277...\
HOST=0.0.0.0 PORT=6277 DANGEROUSLY_OMIT_AUTH=true npx @modelcontextprotocol/inspector npx @modelcontextprotocol/server-everything &

echo \Services started successfully!\
