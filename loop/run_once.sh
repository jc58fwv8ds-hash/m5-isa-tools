#!/bin/zsh
# one launchd firing of isaloop: skip if a previous firing still runs, otherwise run the queue to its end (yielding to
# heavy measurements, stopping on the disk and size limits as isaloop.py does)
D=${0:a:h}
LOCK=$D/.run.lock
if ! mkdir $LOCK 2>/dev/null; then
  # a stale lock (no isaloop process) is cleared
  if ! pgrep -f "$D/isaloop.py run" >/dev/null; then rmdir $LOCK 2>/dev/null; mkdir $LOCK || exit 0; else exit 0; fi
fi
trap 'rmdir $LOCK 2>/dev/null' EXIT
cd $D && /usr/bin/python3 $D/isaloop.py run
