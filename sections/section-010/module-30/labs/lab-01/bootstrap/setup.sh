#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab.
set -euo pipefail
lab="ats-148-lab-010-03-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/help-148-010-03-01
quiet_login_message
ensure_manuals
new_workspace "$workspace"
student_file "$workspace/cargo-weights.txt" <<'FILE'
120 water tanks
9 spare gloves
1500 fuel cells
45 food boxes
300 oxygen tanks
7 star charts
FILE
