# Catch Human Attention

A macOS agent skill that lets you know when a task finishes. Ask for a dialog, a spoken update, or a chime so you can step away from the chat.

## 🚀 Install with your AI agent

No terminal commands or manual configuration required. Just copy and paste this prompt into your AI coding agent on your Mac.

Install and configure the Catch Human Attention skill for me.

GitHub: https://github.com/MightyTMZ/catch-human-attention

Please handle the entire setup yourself:

1. Read the README and SKILL.md, and review the scripts before running them.
2. Verify that my environment supports the skill.
3. Install the skill globally in the appropriate skills directory for your agent, making it available across all my projects.
4. Update your persistent global instructions (AGENTS.md, CLAUDE.md, or equivalent) to automatically use this skill in every future session, regardless of the project or task. Preserve my existing instructions.
5. Ask me once per session whether I prefer an on-screen alert, voice alert, or chime. Default to an on-screen alert.
6. Automatically notify me whenever you finish a task, unless I explicitly disable alerts.
7. Run a test alert to verify the installation works.
8. Confirm what you installed, what you changed, and whether I need to restart my agent.

Handle all necessary setup and troubleshooting yourself. Only involve me if you genuinely need my permission or input. If anything is unsupported, explain the limitation clearly.

———

Or, for people who want an even shorter prompt:

Install https://github.com/MightyTMZ/catch-human-attention
globally and configure yourself to automatically use it
in every future session across all projects. Follow the
skill's instructions, preserve my existing configuration,
and send me a test alert when you're done. Handle the
entire setup for me.


## Choose an alert

| Mode | What happens when the task finishes |
| --- | --- |
| On-screen (default) | A **Session Done** dialog shows the provider, model, topic, and session ID. |
| Voice | A spoken update uses a nickname in place of the session ID. If speech fails, the dialog opens instead. |
| Chime | The macOS Glass sound plays without speech or a dialog. |

You can change modes or disable alerts in chat. Each new session starts with the on-screen default. In a shared space, choose the chime to keep session details private.

See [SKILL.md](catch-human-attention/SKILL.md) for all three commands and how the agent chooses safe labels.

## License

[MIT](LICENSE)

## Community Integrations

Innernet - https://innernet.live/skills/mightytmz-catch-human-attention
