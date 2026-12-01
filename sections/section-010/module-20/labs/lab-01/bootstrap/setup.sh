#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab.
set -euo pipefail
lab="ats-148-lab-010-02-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/shell-148-010-02-01
quiet_login_message
telemetry=/srv/telemetry
sudo rm -rf "$telemetry"
root_file "$telemetry/flight-log-2026-11-30.txt" <<'FILE'
2026-11-30T06:00:00Z launch window open
2026-11-30T06:12:40Z stage 1 separation
2026-11-30T06:21:05Z orbit reached
FILE
root_file "$telemetry/deep-space-network-station-canberra/summary-2026-11-30.txt" <<'FILE'
station: Canberra
contacts: 14
lost signals: 0
FILE
root_file "$telemetry/deep-space-network-station-madrid/summary-2026-11-30.txt" <<'FILE'
station: Madrid
contacts: 11
lost signals: 1
FILE
new_workspace "$workspace"
# The earlier session: the flight log was copied into the workspace, then
# removed by mistake.
student_file "$student_home/.bash_history" 0600 <<'FILE'
ls /srv/telemetry
less /srv/telemetry/flight-log-2026-11-30.txt
cp /srv/telemetry/flight-log-2026-11-30.txt ~/shell-148-010-02-01/flight-log.txt
rm ~/shell-148-010-02-01/flight-log.txt
df -h /
FILE
