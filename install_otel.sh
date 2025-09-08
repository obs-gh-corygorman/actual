#!/bin/bash

set -e

echo "=== OpenTelemetry Dependency Installation and Build Script ==="
echo "Working directory: $(pwd)"
echo ""

cd /tmp/observe-ai-obs-gh-corygorman-actual-JXUVVj

echo "1. Running yarn install to install OpenTelemetry dependencies..."
yarn install

echo ""
echo "2. Verifying OpenTelemetry packages are now in yarn.lock..."
otel_count=$(grep @opentelemetry yarn.lock | wc -l)
echo "Found $otel_count OpenTelemetry entries in yarn.lock"

echo ""
echo "3. Building sync-server package..."
yarn workspace @actual-app/sync-server build

echo ""
echo "4. Running TypeScript check..."
yarn typecheck

echo ""
echo "5. Running lint check..."
yarn lint

echo ""
echo "=== Installation and Build Complete ==="