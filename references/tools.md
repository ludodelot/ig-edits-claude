# Tool map

Names seen in Edits 460.0.0. This is an orientation map, not a schema: the list changes with the version, the account and the open screen. Check parameters in the live tool list.

## Read

| Need | Tools |
|---|---|
| Conventions, catalogs, recipes | `getCapabilities` |
| What the window shows | `screenshot` |
| Timeline and one element | `elements`, `getElement` |
| Library | `mediaBin`, `getMediaPanelItems` |
| Position and scale | `getTransform`, `getTransformKeyframes` |
| Unedited source frames | `captureSourceFrames` |
| Edited frames | `captureFrame`, `previewVideo` → `previewVideoStatus` → `previewVideoFrames` |
| Audio level | `sampleOutputLevel` |

Two kinds of id are easy to mix up. An **element id** is a clip on the timeline. An **aliasId** is an item in the media library. Replacement tools often want the aliasId of the new media and the element id of the old clip.

## Build the timeline

- Projects: `createProject`, `duplicateProject`, `deleteProject`, `createVersion`.
- Import: `addMediaFromPath` imports and places on the timeline. `importToMediaPanel` and `importToMediaBin` only import.
- Place: `addMediaPanelItemsToTimeline`, `addLibraryMedia`. With no position given, items land at or near the playhead. Ask for the end of the timeline explicitly.
- Cut: `splitAt`, `transcriptJumpCut`, `findPauses`, plus trim, slip and move, which can be batched (up to 128 edits per undo step).
- Swap a shot and keep its slot: `replaceElementMedia`.
- Linked audio: J-cut and L-cut tools, and `realignLinkedAudio`. Trimming a clip already trims its linked audio, so do not trim it twice.

## Frame and motion

- `setCanvas` sets aspect ratio and frame rate.
- `autoReframe` fills the canvas and keeps the subject in view.
- `setTransform` uses normalized coordinates: 0 to 1, origin top left, centre at 0.5 / 0.5.
- Keyframes: `setTransformKeyframe`, `setTransformKeyframes`, `removeTransformKeyframe`, `setKeyframeEasing`, `toggleMaskKeyframe`.
- Speed: `setSpeed`, `listSpeedCurvePresets`.
- Layouts: two-panel split layouts are a single tool.

## Text and captions

- `generateCaptions`, `listCaptionStyles`, `setCaptionStyle`, `setCaptionHighlights`, `setCaptionHighlightColor`.
- `createTextSticker`, `listTextPresets`, `listTextAnimations`, `setTextAnimation`, `setTextVisibility`.
- `transcribeClip` returns lines and word times without changing the timeline.
- `importAccountFont` for `.ttf` and `.otf` files.
- `applyTextToSpeech`.

## Look

- `listCatalogKinds` lists the catalog families: transitions, video effects, filters, LUTs, text animations and presets, caption styles, speed curves, fonts, emphasis styles and mask shapes. It also says which tool applies each one.
- `setColorGrade` for sliders, wheels, HSL and curves. Prefer deltas for relative requests.
- `applyLut` for built-in or imported LUTs, `addAdjustmentLayer`, `listEffects`, `addTransition`, `updateCatalogItem`.
- Filter and effect layers cannot take a grade. Grade a clip or an adjustment layer.

Built-in Log to Rec.709 conversions cover Apple Log and Log 2, Canon Log (original, 2 and 3), DJI D-Log and D-Log M, Fujifilm F-Log and F-Log2, Panasonic V-Log and V-Log L, and Sony S-Log2 and S-Log3. Match the LUT to the camera's gamma **and** gamut.

## Sound

- Music: `listMusicTracks`, `getMusicTrackDetails`, `addMusicTrack`, `removeMusicTrack`.
- Effects: `searchSoundEffects`, `previewSoundEffect`, `addSoundEffect`, `replaceSoundEffect`.
- `setVolume` takes a linear gain: 0 is silent, 1 is unchanged, 10 is +20 dB.
- Voiceover and teleprompter tools need the user at the microphone.

## Deliver

`setExportSettings`, `export`, `exportStatus`, `cancelExport`, `shareToInstagram`, `exportMcomp` (a project archive). See [publishing.md](publishing.md).
