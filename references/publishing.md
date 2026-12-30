# Export and publish

## Export

1. Set resolution, aspect ratio, quality, dynamic range and frame rate **together** in the first `setExportSettings` call. Later calls can change one.
2. The output is HEVC. If a client needs H.264, convert a copy afterwards:

   ```bash
   ffmpeg -i in.mp4 -c:v libx264 -crf 18 -pix_fmt yuv420p -c:a copy out_h264.mp4
   ```

   Use this for SDR exports. HDR needs tone mapping first.
3. Leave the path out to use the default folder, or give one under `~/Movies` or the export folder from Settings. Existing files are not overwritten, so the final name can differ from the one you asked for.
4. Poll `exportStatus` until it finishes, and use the output path **it** returns. If `export` says it is queued until the turn ends, do not poll; tell the user where the file will appear.
5. Verify the file:

   ```bash
   ffprobe -v error -show_entries stream=codec_name,width,height,r_frame_rate -show_entries format=duration -of default=nw=1 out.mp4
   ```

## Share to Instagram

`shareToInstagram` posts for real. Before calling it, write this in chat and wait for a yes:

```text
Account:  @…
Project:  …
Audience: trial (non-followers first) / everyone
Caption:  …
Cover:    …
```

One yes covers one post. After posting, report what the app returned. If the result is unclear, check the profile before trying again, because a second call can post twice.

## Trial reels

A trial reel is shown to non-followers first. In 460.0.0 the Share to Instagram window contains:

- an audience choice with a trial option, for eligible accounts;
- a choice between sharing with followers automatically if the trial does well, or deciding by hand;
- a warning when few trial reels are left, and a block when none are.

**Not confirmed:** whether `shareToInstagram` lets an agent set the trial option. Read its live parameters. If there is no trial parameter, prepare and export the reel, then ask the user to open the share window, choose trial and press Share. Never share it as a normal reel "for now".

If the option is missing in the window, the account may not be eligible. The Instagram phone app is the other place to check.

## Before posting

- Music is still in the export, and its licence fits the use.
- Text is readable on the busiest shot and clear of Instagram's interface.
- The cover frame works as a small thumbnail.
- AI-generated or AI-edited media carries the right label.
- People, places and tags are correct.
