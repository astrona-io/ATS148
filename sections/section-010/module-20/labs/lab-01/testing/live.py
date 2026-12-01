# The lab's own checks. check.py runs this file with wants(), answer(),
# read(), stat(), student_shell() and the other helpers defined.
import re

COMMAND = 'cp /srv/telemetry/flight-log-2026-11-30.txt ~/shell-148-010-02-01/flight-log.txt'

if wants('history-command'):
    require_workspace()
    # A line copied from `history` may keep its number; drop it.
    lines = {re.sub(r'^\s*\d+\s+', '', line).strip() for line in answer('rerun-command.txt').splitlines() if line.strip()}
    assert lines == {COMMAND}, 'rerun-command.txt does not hold only the cp command from the history'

if wants('rerun'):
    require_workspace()
    assert read(WORKSPACE + '/flight-log.txt') == read('/srv/telemetry/flight-log-2026-11-30.txt'), \
        'flight-log.txt is not a copy of the flight log'

if wants('completion-copy'):
    require_workspace()
    source = '/srv/telemetry/deep-space-network-station-canberra/summary-2026-11-30.txt'
    assert read(WORKSPACE + '/telemetry-summary.txt') == read(source), \
        'telemetry-summary.txt is not a copy of the Canberra summary'
