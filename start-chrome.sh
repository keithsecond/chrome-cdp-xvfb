#!/bin/bash

# Cleanup stale profile from old containers
rm -f /data/SingletonLock /data/SingletonCookie /data/SingletonSocket

# Wait for the Xvfb display (started by supervisord) to be ready so Chrome
# never races the X server on a cold start or a restart. We poll for the X
# socket rather than xdpyinfo so no extra X11 client package is needed.
XNUM="${DISPLAY##*:}"; XNUM="${XNUM%%.*}"
for i in $(seq 1 30); do
  if [ -S "/tmp/.X11-unix/X${XNUM:-99}" ]; then
    break
  fi
  if [ "$i" -eq 30 ]; then
    echo "X server ${DISPLAY:-:99} not ready after 15s" >&2
    exit 1
  fi
  sleep 0.5
done

exec google-chrome \
  --user-data-dir=/data/ \
  --remote-debugging-port=9223 \
  --remote-debugging-address=0.0.0.0 \
  --no-sandbox \
  --window-size=811,605 \
  --disable-dev-shm-usage \
  --no-first-run \
  --no-default-browser-check

