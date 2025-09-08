# OpenTelemetry Deployment Fix

## Problem
The Netlify deployment fails with "Run Redirect rules" error (null output) because the OpenTelemetry dependencies declared in `packages/sync-server/package.json` were never installed via `yarn install`.

## Root Cause
- OpenTelemetry instrumentation code is correctly implemented in:
  - `packages/sync-server/src/otel.ts` (complete setup)
  - `packages/sync-server/src/app.ts` (integration)
  - `packages/sync-server/src/app-sync.ts` (endpoint instrumentation)
- All 11 OpenTelemetry dependencies are properly declared in package.json
- **However**, yarn.lock contains 0 OpenTelemetry packages (grep count = 0)
- Build fails because TypeScript cannot import missing OpenTelemetry modules

## Solution

### Step 1: Install Dependencies
```bash
cd /tmp/observe-ai-obs-gh-corygorman-actual-JXUVVj
yarn install
```

### Step 2: Verify Installation
```bash
# Should show 11+ OpenTelemetry packages
grep -c "@opentelemetry" yarn.lock
```

### Step 3: Build and Test
```bash
yarn workspace @actual-app/sync-server build
yarn typecheck
yarn lint
```

### Step 4: Verify Deployment
The Netlify deployment will succeed once dependencies are installed and the project builds.

## Expected Dependencies to be Installed
After running `yarn install`, these packages will be added to yarn.lock:

1. `@opentelemetry/api@^1.9.0`
2. `@opentelemetry/api-logs@^0.203.0`
3. `@opentelemetry/auto-instrumentations-node@^0.62.0`
4. `@opentelemetry/exporter-logs-otlp-http@^0.203.0`
5. `@opentelemetry/exporter-metrics-otlp-http@^0.203.0`
6. `@opentelemetry/exporter-trace-otlp-http@^0.203.0`
7. `@opentelemetry/resources@^2.0.1`
8. `@opentelemetry/sdk-logs@^0.203.0`
9. `@opentelemetry/sdk-metrics@^2.0.1`
10. `@opentelemetry/sdk-node@^0.203.0`
11. `@opentelemetry/semantic-conventions@^1.36.0`

## OpenTelemetry Features Implemented

### Tracing
- Automatic instrumentation for HTTP, Express, database operations
- Manual spans for sync operations with detailed attributes
- Error tracking with span status and exception recording

### Metrics
- HTTP request counter with labels (method, status_code, route)
- Request duration histogram
- Active connections up/down counter

### Logging
- Structured logging with OpenTelemetry integration
- Trace correlation in all log entries
- JSON-formatted logs with severity levels

### Configuration
- Environment variable support:
  - `OTEL_EXPORTER_OTLP_ENDPOINT` (default: http://localhost:4318)
  - `OTEL_EXPORTER_OTLP_BEARER_TOKEN` for authentication
- OTLP HTTP exporters for all telemetry types
- Graceful shutdown handling

## Verification Commands
Use the provided `install_otel.sh` script to execute all steps:
```bash
chmod +x install_otel.sh
./install_otel.sh
```

This will install dependencies, verify the installation, build the project, and run quality checks.