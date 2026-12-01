#!/usr/bin/env bash
# Checks that the playground is ready. Grades nothing.
set -euo pipefail
grep -q "^ID=ubuntu" /etc/os-release && getent passwd student >/dev/null
