#!/usr/bin/env bash
set -euo pipefail
echo "Create a Pipeline job in Jenkins pointing to your Git repo."
echo "Ensure a NodeJS tool named 'node-18' is configured in Manage Jenkins -> Tools."
echo "Grant sudo for Jenkins to run scripts/deploy.sh without password."
