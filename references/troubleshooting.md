# Troubleshooting

| Symptom | Likely cause | What to do |
|---|---|---|
| No Edits tools in Claude | Server added during this session, or Edits is closed | Open Edits, start a new session, check `/mcp` |
| "Access token required" | Token missing or regenerated | User copies a fresh command from Settings > Automation, removes the old server and adds it again |
| Connection refused | Server off, or the port changed | Check the toggle and port, then copy the command again |
| A tool in this skill is missing | Wrong screen, other version, or not available to the account | Check home versus editor, call `getCapabilities`, use the live list |
| `path_not_granted` | File outside the readable folders | User adds the folder to Agent folders, or drags the file into the media panel |
| `agent_folder_read_only` | Export into an agent folder | Export to `~/Movies/Edits/Exports` and copy it afterwards |
| LUT, font or relink refused | Agent folders do not apply to these | Put the file under `~/Movies` |
| Export settings rejected | Quality fields only partly set | Send all five together |
| Export has no music | A licensed song ran past 90 seconds | Shorten it, or use music the user owns |
| "Another edit is in progress" | Previous change still settling | Wait, then retry once |
| Playback or preview does not start | Player still loading after an edit | Read the returned status before trying again |
| A J-cut or L-cut comes back clamped | It hit a neighbouring clip or the end of the source | Report how far it got; do not move other clips to force it |
| Clip has bars at the sides | Too wide to fill the frame automatically | Reframe it, or ask whether the bars are wanted |
| Transcript id not found | Only the most recent transcripts are kept | Transcribe again |

## When something went wrong

1. Stop editing and read the timeline again.
2. Say what changed and what did not.
3. Undo only your own steps, and only while the user has not edited since. Otherwise ask.

## Moving a project to iPhone

Sending a project to the phone makes an independent copy. Some desktop features are flattened on the way, so finish keyframes, masks, speed curves and caption styling on the Mac first.
