---
name: catch-human-attention
description: Use when the user asks for a local macOS alert at task completion. Default to an on-screen alert. Offer voice or a sound-only chime on request. 
---

# Catch human attention

## Choose once per session

Start every new session in on-screen mode. When this skill first applies, ask in chat unless the user already chose a mode this session.

> For this session, would you prefer an on-screen alert (default), a voice alert, or just a chime?

Ask asynchronously when possible and continue working. If the answer is absent or unclear, keep the on-screen default. Honor the latest explicit choice, including a request to disable alerts. Never carry a preference into another session.

## Give the user a safe way back

For sound only, skip this section. The chime takes no session information.

Treat on-screen and spoken alerts as public. Use short, single-line labels. Pass each label as a separate argument, using an argument array when possible. In a shell command, single-quote each label and escape embedded apostrophes (for example, `'Today'\''s overview'`). Never paste unquoted text into a command.

Get the current conversation ID from the host agent. Use `Unknown` if it is unavailable or sensitive. Never use an authentication token, cookie, or credential as an ID.

- **On screen** pass the actual conversation ID as the fourth argument.
- **Voice** pass a harmless nickname such as `Blue 7` as the fourth argument. Mention it in chat and reuse it for this session. Pass the actual ID as the fifth argument for on-screen fallback only. Never speak the ID.

### Choose the topic

1. Use the topic or feature name the user explicitly gave for this task in the current session, such as `Saved Filters`, if safe. Preserve its punctuation and language.
2. If there is no safe explicit topic, tailor the label to the alert mode.
   - **On screen** include enough detail to distinguish similar sessions, such as `Dashboard filter reset` or `CSV export column order`.
   - **Voice** keep it broad and brief, such as `Dashboard work` or `Export update`.

Never reveal sensitive information, even in a user-supplied topic. Omit personal names, confidential feature or project names, paths, URLs, credentials, private figures and excerpts. If even the category is sensitive, use `Session update`.

### Refresh the model label before each on-screen or voice alert

Read the active turn's provider, full model name (including version and variant), and reasoning effort immediately before sending. These can change mid-session. Never reuse an earlier label, a configured default, or an example.

If the agent does not expose these details directly, check its session metadata for the latest turn in this conversation only. Extract only the fields needed for the alert. Keep raw metadata out of chat.

Pass the public provider as the first argument. Combine the full model name and effort into the second argument. For example, `gpt-6.3-astra` with `xhigh` becomes `GPT-6.3 Astra xhigh`. Preserve the reported effort level. If a detail is unavailable, use the most specific verified name and mark missing effort as `effort unknown`. Use `Unknown` for an unavailable provider or model.

## Send one alert

When the work finishes, run the selected command from the skill directory with access to the user's macOS desktop and audio as needed. Replace the example labels with the safe labels above.

Default on-screen alert

```sh
/bin/sh scripts/session_done_alert.sh 'OpenAI' 'GPT-6.3 Astra xhigh' 'Dashboard filter reset' '<session-id>'
```

Explicitly selected voice alert

```sh
/bin/sh scripts/session_done_voice_alert.sh 'OpenAI' 'GPT-6.3 Astra xhigh' 'Dashboard work' 'Blue 7' '<session-id>'
```

Sound only, with no speech or popup

```sh
/bin/sh scripts/session_done_sound_alert.sh
```

The voice script automatically opens the on-screen alert once if speech fails. Do not trigger a second fallback. Run the command asynchronously because a dialog can wait for dismissal. If the selected script fails, report it in chat. Never switch a sound-only request to another mode.

### If permission is denied

Report the error in this session. Name the affected script and give the user one copyable command using its quoted absolute path. Leave permission changes to the user.

- If direct execution failed because the owner's execute bit is missing, suggest `chmod u+x '/path/to/scripts/session_done_alert.sh'`. Substitute the actual script path.
- The `/bin/sh` commands above only need read access to the script. If the user owns it and the owner's read bit is missing, suggest `chmod u+r` with that path.
- If the cause is unclear, offer `ls -le` with that path to inspect permissions. If macOS or the sandbox blocked a separate command, identify that restriction instead of suggesting a script permission change.
