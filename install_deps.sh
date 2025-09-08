#!/bin/bash
cd /tmp/observe-ai-obs-gh-corygorman-actual-JXUVVj
echo "Running yarn install..."
yarn install
echo "Installation complete. Checking if OpenTelemetry packages are now in yarn.lock..."
grep -c "@opentelemetry" yarn.lock || echo "No OpenTelemetry packages found in yarn.lock"
echo "Attempting to build sync-server..."
yarn workspace @actual-app/sync-server build
echo "Build attempt complete."