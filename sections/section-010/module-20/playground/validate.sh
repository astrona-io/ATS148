#!/usr/bin/env bash
# Checks that the playground is ready. Grades nothing.
set -euo pipefail
test -f /srv/telemetry/flight-log-2026-11-30.txt && test -s /home/student/.bash_history
