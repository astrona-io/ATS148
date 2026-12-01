# The lab's own checks. check.py runs this file with wants(), answer(),
# read(), stat(), student_shell() and the other helpers defined.
SORTED = '\n'.join([
    '1500 fuel cells',
    '300 oxygen tanks',
    '120 water tanks',
    '45 food boxes',
    '9 spare gloves',
    '7 star charts',
])

if wants('numeric-option'):
    require_workspace()
    assert answer('numeric-option.txt') in ('-n', '--numeric-sort'), \
        'numeric-option.txt does not name the sort option that compares numbers'

if wants('sorted-weights'):
    require_workspace()
    assert answer('sorted-weights.txt') == SORTED, \
        'sorted-weights.txt is not cargo-weights.txt sorted by number, largest first'

if wants('command-name'):
    require_workspace()
    assert answer('command-name.txt') == 'tail', 'command-name.txt does not name the command that prints the end of files'
