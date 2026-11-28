# videoEdit

Workspace for editing Chinese talking head (口播) videos for Xiaohongshu (小红书) with the two project skills in `.claude/skills/`. They are vendored unchanged from [QQTangBa/cangshu-koubo-video-skills](https://github.com/QQTangBa/cangshu-koubo-video-skills) (Apache 2.0, license and notice in `third_party/cangshu-koubo-video-skills/`). Do not edit the skill files unless the user asks; prefer updating from upstream (see README).

They only run on macOS with Apple silicon. `setup_mac.sh` installs the tools and downloads the Whisper model.

## Which skill for what

* `cangshu-koubo-wudongxiao`: cuts flubs, repeats and long pauses, renders a 9:16 (1080×1920) video with captions and a progress bar. Plays full screen on 小红书.
* `cangshu-koubo-motion-edit`: builds on the first one, renders a 3:4 (1080×1440) video with motion graphics, sound effects and a 3:4 cover. 3:4 matches the 小红书 feed card.

## Where things go in this repo

* Raw footage: `footage/`.
* Edit projects: `projects/<稿名>_剪辑/` for the 9:16 version and `projects/<稿名>_动效/` for the 3:4 version. Use these when the skill says to ask where the project goes, unless the user names another place.
* Sound effect library: `sfx/`. Only download it after the user agrees, as the skill requires: `python3 .claude/skills/cangshu-koubo-motion-edit/scripts/fetch_sfx_library.py sfx`, then pass `--library sfx` to `build_sfx.py` (or set `KOUBO_SFX_LIB` to the absolute path of `sfx`).
* When creating a motion project with `new_project.sh`, set `KOUBO_REMOTION_CACHE` to the absolute path of `projects` so later projects reuse the Remotion `node_modules` of earlier ones instead of reinstalling.
* `footage/`, `projects/`, `sfx/` and all media files are gitignored. Never commit videos, audio or downloaded sound effects.
