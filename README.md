# DevOps Engineer – Junior Assignment

This repo contains everything for the CI/CD + Deployment + Monitoring assignment.

## Objective
- CI/CD pipeline with Jenkins
- Deploy Node.js app via NGINX + HTTPS (Let's Encrypt)
- Secure Jenkins with Matrix-based Security
- Add Monitoring (Prometheus + Grafana)

## Step-by-Step Guide

### 1. Server Prep
```bash
sudo bash scripts/install_node_nginx_ssl.sh
sudo bash scripts/install_jenkins.sh
```

### 2. Jenkins
- Install NodeJS plugin
- Tools → NodeJS → add **node-18**
- Create Pipeline job → point to this GitHub repo

### 3. Deploy script sudo
```bash
echo "jenkins ALL=(ALL) NOPASSWD: /bin/bash $(pwd)/scripts/deploy.sh" | sudo tee /etc/sudoers.d/jenkins
sudo visudo -cf /etc/sudoers.d/jenkins
```

### 4. DNS + SSL
- Your domain: **devlogin.nextastra.com**
```bash
sudo bash scripts/enable_nginx_ssl.sh
```

### 5. Monitoring
```bash
sudo bash scripts/monitoring_setup.sh
```

### 6. Validate
- App: `https://devlogin.nextastra.com/health` → `{"status":"ok"}`
- Jenkins pipeline green
- Grafana dashboard visible

### 7. Screenshots
Put images in `docs/screenshots/`:
- Jenkins success
- Matrix-based security
- HTTPS site in browser
- Grafana dashboard

---
**End of Assignment Repo**
