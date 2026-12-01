#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-148-lab-010-03-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/help-148-010-03-01
student_bash "cd '$workspace' && echo --numeric-sort > numeric-option.txt"
student_bash "cd '$workspace' && sort -n -r cargo-weights.txt > sorted-weights.txt"
student_bash "cd '$workspace' && echo tail > command-name.txt"
