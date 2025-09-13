# AustenTel ACS Server Documentation

## ���� Overview

This repository contains comprehensive documentation for the AustenTel ACS (AustenTel Communication System) server infrastructure, including port configurations, PM2 service management, and system administration guides.

## ������ Server Information

- **Server**: 10.152.0.71
- **OS**: Fedora Linux 41 (Server Edition)
- **Access**: VPN Required
- **Services**: 4 Active Services

## ���� Documentation Structure

### Core Documentation
- **[Port Documentation](docs/PORT_DOCUMENTATION.md)** - Complete port and service reference
- **[Quick Reference](docs/QUICK_REFERENCE.md)** - Essential commands and URLs
- **[PM2 Configuration](docs/PM2_CONFIGURATION.md)** - Process management setup
- **[Service Management](docs/SERVICE_MANAGEMENT.md)** - Starting, stopping, and monitoring services

### Configuration Files
- **[Firewall Rules](configs/firewall-rules.md)** - Firewall configuration
- **[Environment Variables](configs/environment-variables.md)** - Service environment setup
- **[Docker Configurations](configs/docker-configs.md)** - Container configurations

### Scripts
- **[Service Scripts](scripts/)** - Automation scripts for service management
- **[Backup Scripts](scripts/backup/)** - System backup procedures
- **[Monitoring Scripts](scripts/monitoring/)** - Health check and monitoring

## ���� Quick Start

### Access Services
- **ACS Chat Hub**: http://10.152.0.71:3210
- **ACS Voice Hub**: http://10.152.0.71:3211
- **MCP Inspector**: http://10.152.0.71:6274

### Essential Commands
`ash
# Check all services
netstat -tlnp | grep -E ':(3210|3211|6274|6277)'

# Check firewall
firewall-cmd --list-ports

# View service logs
journalctl -f -u service-name
`

## ���� Service Architecture

### Port 3210 - ACS Chat Hub
- **Technology**: Next.js React Application
- **Purpose**: Main chat interface
- **Location**: /opt/acs-chat-hub/

### Port 3211 - ACS Voice Hub Pro
- **Technology**: React + Express
- **Purpose**: Voice communication management
- **Location**: /opt/AustenTel-ACS/

### Port 6274 - MCP Inspector Web
- **Technology**: MCP Inspector Client
- **Purpose**: Debug and test MCP servers
- **Location**: MCP Inspector package

### Port 6277 - MCP Inspector Proxy
- **Technology**: MCP Inspector Server
- **Purpose**: MCP communication proxy
- **Location**: MCP Inspector package

## ���� Monitoring

### Health Checks
- Service status monitoring
- Port availability checks
- Resource usage tracking
- Error log monitoring

### Alerts
- Service down notifications
- Port accessibility alerts
- Resource threshold warnings
- Security event notifications

## ���� Security

### Access Control
- VPN-only access
- Firewall protection
- Service authentication
- Audit logging

### Best Practices
- Regular security updates
- Service isolation
- Secure configuration
- Access monitoring

## ���� Support

- **Documentation**: This repository
- **Issues**: GitHub Issues
- **Contact**: AustenTel Support Team
- **Last Updated**: September 13, 2025

## ���� Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Update documentation
5. Submit a pull request

## ���� License

This documentation is proprietary to AustenTel and is intended for internal use only.

---

*For detailed information, please refer to the specific documentation files in the docs/ directory.*
