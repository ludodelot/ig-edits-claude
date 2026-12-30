# Recipes

Each recipe assumes you have read the timeline first. Check exact parameters in the live tool list.

## 1. Rough cut from a folder

1. Confirm the folder is inside `~/Movies` or an agent folder.
2. Create a project and set the canvas (9:16 at 30 fps is a common choice for Reels).
3. Import the clips to the media panel, not straight to the timeline.
4. Look at source frames of every clip before choosing. File names say little.
5. Share the cut list: clip, in, out, reason.
6. Place clips in order, giving source in and out points and asking for the end of the timeline.
7. Check that every shot fills the frame. Wide shots in a vertical canvas can stay letterboxed; the reply says so.
8. Preview the full cut.

## 2. Talking head jump cut

1. Call `transcriptJumpCut` with the clip id only. It removes dead air, hesitations, stutters and clear retakes in one undo step.
2. Read the review it returns. Judge the uncertain retakes yourself from the transcript, then call again with the piece to recut and the retakes to remove.
3. To restore or remove a line later, recut from any piece of that cut. Do not delete the pieces and add the clip again.
4. Listen for clipped words at the joins, or ask the user to. Frames cannot show this.
5. Generate captions **after** the cut.

## 3. Captions

1. `generateCaptions`. Running it again replaces the earlier captions for that source.
2. Proofread names, brands, numbers and mixed languages.
3. Choose a style from `listCaptionStyles`.
4. Highlight few words. A highlight on every line highlights nothing.
5. Render frames over the brightest and busiest shots. Keep text away from the bottom and right edge, where Instagram draws its interface.

## 4. Landscape to vertical

1. Use the "9:16 version for clips" tool. It creates a separate version, so the original stays intact.
2. If it comes back with questions, ask the user those questions, then call it again with the chosen mode.
3. Check each shot where the subject moves, and every shot with two people.
4. Fix single shots with `setTransform` or keyframes.

## 5. Cut to music

1. Ask which song, and whether the export will be used outside Instagram. Catalog music may not be licensed there.
2. Add the music first, then read its beats from the beats tools or panel.
3. Put cuts on strong beats, not on every beat. Let some shots run for two or four.
4. Set a new cut's source range so the action peaks on the beat.
5. Keep a single licensed song under 90 seconds.

## 6. Log footage

1. Find the camera's gamma and gamut from metadata or from the user. Do not guess from a flat-looking frame.
2. Apply the matching Log to Rec.709 LUT to each clip.
3. Correct exposure and white balance per clip so the shots match.
4. Put the creative look on one adjustment layer over the whole video.
5. Compare frames side by side, with skin and skies first.

## 7. Variations for trial reels

A test is only useful when one thing changes.

1. Finish one master.
2. Duplicate the project once per variation.
3. Change one variable: the first two seconds, the on-screen hook, the length or the music.
4. Name each project after its variable, such as `lisbon_hook-question`.
5. Export, verify, then share each one as a trial under the rules in [publishing.md](publishing.md).

## 8. Review an existing edit

Change nothing. Render evenly spaced frames, read captions and element timing, then report: is the first second clear, is any text unreadable, does any shot overstay, are there gaps, black frames or silent parts. Give timecodes and suggested fixes, and ask which to apply.
