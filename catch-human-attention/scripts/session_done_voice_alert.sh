#!/bin/sh

# Keep the spoken nickname separate from the optional on-screen ID.
nickname=${4:-Current session}
session_id=${5:-Unknown}
if [ "$nickname" = "$session_id" ]; then
    nickname="Current session"
fi

say "Session done. Provider: $1. Model: $2. Topic: $3. Session: $nickname." ||
    exec /bin/sh "$(dirname "$0")/session_done_alert.sh" "$1" "$2" "$3" "$session_id"
