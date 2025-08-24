module.exports = {
  apps : [{
    name: "sample-node-app",
    script: "server.js",
    cwd: "/opt/sample-node-app",
    instances: 1,
    autorestart: true,
    watch: false,
    env: {
      PORT: 3000,
      NODE_ENV: "production"
    }
  }]
}
