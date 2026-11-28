# videoEdit

AI editing for 小红书 talking head (口播) videos, run by Claude Code on your Mac.

This repo bundles the two Claude Code skills from [QQTangBa/cangshu-koubo-video-skills](https://github.com/QQTangBa/cangshu-koubo-video-skills) as project skills, so they load automatically whenever you open this folder in Claude Code.

| Skill | What you get | Best use on 小红书 |
|---|---|---|
| `cangshu-koubo-wudongxiao` | Flubs, repeats and long pauses cut out, smooth cuts, subtle zoom, captions with highlighted keywords, chapter progress bar. 9:16, 1080×1920. | Full screen playback |
| `cangshu-koubo-motion-edit` | Everything above plus motion graphics scenes, data cards, big kinetic text, sound effects, person cutout and a 3:4 cover. 3:4, 1080×1440. | Matches the 3:4 feed card |

Everything runs locally. No paid APIs are called.

## Requirements

* A Mac with an Apple M chip (Windows and Linux are not supported by these skills)
* [Homebrew](https://brew.sh)
* Claude Code

## One time setup

```bash
git clone https://github.com/cozypet/videoEdit.git
```

```bash
cd videoEdit
```

```bash
bash setup_mac.sh
```

The script installs ffmpeg, uv and Node with Homebrew if they are missing, asks macOS to install the Xcode Command Line Tools (needed only for the 3:4 motion version), creates the `footage/`, `projects/` and `sfx/` folders, and downloads the Whisper speech model once (about 1.6 GB). Run it again any time; it skips what is already there.

## Daily use

1. Put your recording in `footage/`. Vertical 3:4 is best; 9:16 also works but loses about 12% at the top and bottom in the 3:4 version.
2. Open this folder in Claude Code.
3. Say one of these:

```
用 cangshu-koubo-wudongxiao 剪一下这条口播：footage/口播.mp4
```

```
用 cangshu-koubo-motion-edit 把 footage/口播.mp4 剪成 3:4 动效版
```

Claude walks through transcribe, cut, captions, render and quality check, and stops to ask you about the chapter summaries, a still frame of the layout, and (for the motion version) style and music. Finished videos land in `projects/`.

### Recording tips (from the skill authors)

* Fixed camera, speaker centered, 15% to 20% headroom, simple background, steady light.
* Want beauty filters, noise reduction or voice enhancement? Do it first in 剪映 or CapCut, export at the same length and a constant frame rate, and tell Claude which file is the original.

## Costs and licenses

* Skill code: Apache 2.0, free. License and notice are in `third_party/cangshu-koubo-video-skills/`.
* Remotion (used by the motion version): free for individuals, nonprofits and small teams; larger companies using it commercially need a Remotion company license. See [remotion.dev/license](https://www.remotion.dev/license).
* Fonts: the skills use built in macOS fonts. Check the font license before using videos commercially.
* Sound effects: not included. Claude asks before downloading them from Mixkit and Kenney (about 3.3 MB) into `sfx/`.
* Background music and images: bring your own licensed files.

## Updating the skills from upstream

```bash
git clone --depth 1 https://github.com/QQTangBa/cangshu-koubo-video-skills.git /tmp/cangshu
```

```bash
rsync -a --delete /tmp/cangshu/skills/cangshu-koubo-wudongxiao/ .claude/skills/cangshu-koubo-wudongxiao/
```

```bash
rsync -a --delete /tmp/cangshu/skills/cangshu-koubo-motion-edit/ .claude/skills/cangshu-koubo-motion-edit/
```

```bash
cp /tmp/cangshu/LICENSE /tmp/cangshu/NOTICE /tmp/cangshu/README.md third_party/cangshu-koubo-video-skills/
```

Currently bundled: upstream commit `9be558b` (10 Nov 2026).
