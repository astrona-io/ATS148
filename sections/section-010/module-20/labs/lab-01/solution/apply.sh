#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-148-lab-010-02-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/shell-148-010-02-01
student_bash "cd '$workspace' && grep '^cp ' ~/.bash_history > rerun-command.txt"
student_bash "cp /srv/telemetry/flight-log-2026-11-30.txt ~/shell-148-010-02-01/flight-log.txt"
student_bash "cd '$workspace' && cp /srv/telemetry/deep-space-network-station-canberra/summary-2026-11-30.txt telemetry-summary.txt"
