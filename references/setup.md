# Setup and security

## Requirements

- An Apple silicon Mac on macOS 15.1 or later. There is no Windows version.
- Edits for Mac from the official page: <https://edits.instagram.com/desktop/>. Version 460.0.0 is not in the Mac App Store.
- An Instagram account to sign in.
- Claude Code. The app also offers commands for Codex and Muse Code.

`scripts/doctor.sh` checks these without reading or printing any token.

## Steps for the user

Claude must not do steps 2 to 4 on the user's behalf.

1. Install Edits and open it.
2. Sign in to Instagram.
3. Open **Settings > Automation** and turn on **Enable Automation Server**.
4. Under **Connect an AI client**, copy the Claude Code command and run it in Terminal. It has this shape:

   ```bash
   claude mcp add --transport http --scope user edits <endpoint> --header "Authorization: Bearer <token>"
   ```

   Always use the command Edits gives you. It fills in the right endpoint, port and token.
5. Under **Agent folders**, add the folder that holds your footage. Subfolders are included.
6. Start a new Claude Code session and check `/mcp`. Edits has to stay open while Claude works.

Then try: *"Use ig-edits-claude. Tell me what is on my Edits timeline, but don't change anything."*

## What the token means

Anyone holding the token can reach your Edits projects while the server is running.

- Run the install command yourself. Do not paste it into a chat, an issue or a screenshot.
- Claude Code stores the header in its own configuration on your Mac, and the command stays in your shell history.
- If the token leaks, regenerate it in Settings > Automation. Existing clients stop working until you add them again.
- Turn the server off when you are not using it.

To disconnect:

```bash
claude mcp remove --scope user edits
```

## Folder access

| Location | Import media | Export | LUT, font, relink |
|---|---|---|---|
| `~/Movies` | yes | yes | yes |
| Agent folders | yes | no | no |
| Export folder from Settings | if Edits can already read it | yes | only if Edits can already read it |
| Anywhere else | no, unless the user picked or dropped the file | no | only if the user picked the file |

Add the narrowest folder that works. Do not add your whole home folder.

## Approvals and the chat panel

Edits can show an "Allow…?" card before an action. The user decides there. Some clients can also hand the conversation to the Edits chat panel with `chat_connect`, `chat_next` and `chat_reply`:

- Connect only if the user wants to continue inside Edits.
- After every `chat_reply`, call `chat_next` again.
- If the user declines, stops the turn or closes the chat, stop.
