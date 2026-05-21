#!/bin/bash

# Script to set up the database and run migrations/seeding.

# Exit immediately if a command exits with a non-zero status.
set -e

# --- Configuration ---
# Reads DATABASE_URL from environment variables. If not set, it will likely fail.
# Example for local testing: export DATABASE_URL="postgresql://user:password@host:port/database?schema=public"
# During simulation, DATABASE_URL is expected to be unset.

PRISMA_CMD="npm run prisma" # Use npm run to execute scripts from package.json
PROJECT_ROOT=$(pwd)
SERVER_DIR="${PROJECT_ROOT}/apps/server"

# --- Functions ---
log() {
  echo "[DB Setup] $1"
}

run_prisma_script() {
  local script_name=$1
  log "Running: ${PRISMA_CMD}:${script_name}"
  # Using npm run to execute scripts defined in package.json
  npm run "$script_name" --prefix "$SERVER_DIR"
}

# --- Main Execution ---
log "Starting database setup..."

# Check if DATABASE_URL is set. For simulation, we warn if not set, but continue.
if [ -z "$DATABASE_URL" ]; then
  log "Warning: DATABASE_URL is not set. Database connection and migration/seeding will likely fail in a real run."
  log "For local testing, set it: export DATABASE_URL=\"postgresql://user:password@host:port/database?schema=public\""
fi

# Check if essential files exist for simulation
if [ ! -f "${SERVER_DIR}/package.json" ]; then
  log "Error: ${SERVER_DIR}/package.json not found. Cannot run npm scripts."
  exit 1
fi
if [ ! -f "${SERVER_DIR}/prisma/schema.prisma" ]; then
  log "Error: ${SERVER_DIR}/prisma/schema.prisma not found. Cannot run Prisma commands."
  exit 1
fi

# Perform Prisma Migrate: Dev (simulated)
# In a real execution, this would attempt to connect and migrate.
log "Simulating database migration..."
run_prisma_script "prisma:migrate:dev"

# Seed the database (simulated)
# Ensure ts-node is available for running the seed script if it were real.
log "Simulating database seeding..."
run_prisma_script "prisma:seed"

log "Database setup and seeding simulation complete."
exit 0
