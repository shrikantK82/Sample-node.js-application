pipeline {
  agent any
  environment {
    NODE_ENV = "production"
    APP_DIR  = "/opt/sample-node-app"
  }
  tools {
    nodejs 'node-18'
  }
  stages {
    stage('Checkout') { steps { checkout scm } }
    stage('Install Dependencies') { steps { dir('app'){ sh 'npm ci || npm install' } } }
    stage('Test') { steps { dir('app'){ sh 'npm test' } } }
    stage('Build') { steps { sh 'echo "No build step for simple Node app"' } }
    stage('Deploy') { steps { sh 'sudo bash scripts/deploy.sh' } }
  }
  post {
    always { archiveArtifacts artifacts: 'docs/screenshots/*', allowEmptyArchive: true }
  }
}
