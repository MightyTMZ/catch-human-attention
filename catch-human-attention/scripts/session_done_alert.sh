#!/bin/sh

# Pass labels as data, keeping them out of the AppleScript source.
exec osascript - "$1" "$2" "$3" "${4:-Unknown}" <<'APPLESCRIPT'
on run argv
    set {providerName, modelName, sessionTopic, sessionLabel} to argv
    set details to "Provider: " & providerName & linefeed & ¬
        "Model: " & modelName & linefeed & ¬
        "Topic: " & sessionTopic & linefeed & ¬
        "Session ID: " & sessionLabel
    tell application "System Events"
        display alert "Session Done" message details
    end tell
end run
APPLESCRIPT
