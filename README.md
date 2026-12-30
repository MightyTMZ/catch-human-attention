# Catch Human Attention

A macOS agent skill that lets you know when a task finishes. Ask for a dialog, a spoken update, or a chime so you can step away from the chat.


## Choose an alert

| Mode | What happens when the task finishes |
| --- | --- |
| On-screen (default) | A **Session Done** dialog shows the provider, model, topic, and session ID. |
| Voice | A spoken update uses a nickname in place of the session ID. If speech fails, the dialog opens instead. |
| Chime | The macOS Glass sound plays without speech or a dialog. |

You can change modes or disable alerts in chat. Each new session starts with the on-screen default. In a shared space, choose the chime to keep session details private.

## Try a chime without an agent

Run this from the repository root to test audio playback.

```sh
/bin/sh catch-human-attention/scripts/session_done_sound_alert.sh
```

See [SKILL.md](catch-human-attention/SKILL.md) for all three commands and how the agent chooses safe labels.

## License

[MIT](LICENSE)
