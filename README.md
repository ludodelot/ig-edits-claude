# ig-edits-claude

[![ci](https://github.com/ludodelot/ig-edits-claude/actions/workflows/ci.yml/badge.svg)](https://github.com/ludodelot/ig-edits-claude/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

A Claude Code skill for editing video in **Edits**, Instagram's editor for Mac.

Edits for Mac includes its own MCP server, so Claude can work on a real project: cut, caption, reframe, grade, preview and export. This skill teaches Claude which tool to use for each job, where the app says no, and when to stop and ask you.

```mermaid
flowchart LR
  You -->|ask in plain words| Claude
  Claude -->|MCP on your Mac| Edits
  Edits -->|frames, status, files| Claude
  Edits -->|project stays editable| You
```

## Install

You need an Apple silicon Mac with macOS 15.1 or later, [Edits for Mac](https://edits.instagram.com/desktop/) and Claude Code.

```bash
git clone https://github.com/ludodelot/ig-edits-claude ~/.claude/skills/ig-edits-claude
~/.claude/skills/ig-edits-claude/scripts/doctor.sh
```

The second command lists what is still missing. Then connect the app:

1. Open Edits and sign in.
2. Go to **Settings > Automation** and turn on **Enable Automation Server**.
3. Copy the Claude Code command shown there and run it in your own terminal. It contains a private token, so do not paste it into a chat.
4. Under **Agent folders**, add the folder with your footage.
5. Start a new Claude Code session.

Details and security notes: [references/setup.md](references/setup.md).

## Try it

- "What is on my Edits timeline? Don't change anything."
- "Make a 30 second vertical rough cut from the clips in this folder."
- "Remove the pauses and retakes from this talking clip, then add captions."
- "Make a 9:16 version of this landscape edit."
- "These clips are S-Log3. Convert them and match the shots."
- "Make three versions with different hooks so I can run them as trial reels."

## What is inside

| File | Content |
|---|---|
| [SKILL.md](SKILL.md) | Working loop, safety rules, tool choice |
| [setup.md](references/setup.md) | Connection, token, folder access |
| [tools.md](references/tools.md) | Map of the tools by job |
| [recipes.md](references/recipes.md) | Rough cut, jump cut, captions, reframe, music, Log, trial reels, review |
| [publishing.md](references/publishing.md) | Export, sharing, trial reels |
| [troubleshooting.md](references/troubleshooting.md) | Errors and fixes |
| [manual.md](references/manual.md) | Editing by hand when nothing is connected |

## Safety

- Claude never asks for, reads or prints your access token.
- Nothing is posted to Instagram without your yes in the chat, for each post.
- If you ask for a trial reel and Claude cannot confirm the trial setting, it stops and leaves the last click to you.

## Status

The notes were written on 30 December 2026 by inspecting **Edits 460.0.0** and reading Instagram's official page. **The recipes have not been run against a live server yet.** The skill tells Claude to trust the app's own tool list over these notes.

Known open question: whether an agent can set the trial option when sharing, or only a person in the share window.

Found a difference? Open an issue with your Edits version and the tool name. Leave out your token and any private project data.

## Not affiliated

This is an independent project. It is not made, endorsed or supported by Instagram, Meta or Anthropic. Edits and Instagram are trademarks of Meta. MIT licensed.
