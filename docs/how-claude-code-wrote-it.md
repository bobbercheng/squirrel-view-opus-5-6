# How Claude Code wrote the code

*This page follows a second run, made with a reconstructed prompt. It is not the log of the run that made the code in this repository.*

Claude Code is a program for the terminal in which the AI model Claude works on a task: it writes files, runs commands and reads the results, including pictures.

Here Claude did not draw or film anything. It wrote Python programs, and the programs make the film: they build the forest, move the squirrel, calculate the light in every frame and compute the sound. No model that generates pictures, video or audio is involved. (Blender's noise filter, Open Image Denoise, is a small neural network, but it only cleans up the rendered frames.)

It worked in a loop: **write one part, render a small test picture, look at it, fix what is wrong, go on to the next part.**

## Where this description comes from

There is no public log of the run that made the code in this repository, and its author does not say which tool he used. So on 25 December 2026 the [reconstructed prompt](../PROMPT.md) was given to Claude Code in an empty folder, and the log was kept. **This whole page describes that second run.** Its code is similar to the code here, but not the same, and it is not in this repository.

| Setting | |
|---|---|
| Tool and model | Claude Code 2.1.358 with Claude Opus 5.6 at `max` effort |
| Prompt | the four lines in [PROMPT.md](../PROMPT.md), sent once, with no further messages |
| Extra note (`CLAUDE.md`) | which programs are installed (Blender 5.1.2, ffmpeg, Python), work only in this folder and offline, leave other programs on the machine alone, deliver the source and one build command, do not render the full film |
| Permission questions | switched off, so it never had to wait for an answer |
| Blocked | web search, GitHub and this project's files. The log shows that it downloaded nothing but Python packages and never opened this project's files |

## What it did, step by step

Times are hours and minutes from the start.

| Time | What Claude did | Closest files in this repository's `src/` |
|---|---|---|
| 0:00 | Looked at the machine: memory, graphics card, what this Blender can do. It wrote no film code for the first 8 minutes. | |
| 0:08 | Wrote its own tools first: noise, meshes, materials. Then leaves with veins, and leaf litter. | `noise.py`, `meshlib.py`, `mats.py`, `tex_leaf.py`, `geo_floor.py` |
| 0:17 | The old oak with its nest hole, then ground, trees, moss, ferns, mushrooms, a log and a puddle. | `tex_bark.py`, `geo_hero.py`, `geo_trees.py`, `geo_floor.py`, `stage.py`, `floor.py` |
| 0:31 | The acorn, the furry forelegs, the squirrel's head and body (we see its face mirrored in the puddle), the hawk. | `geo_floor.py`, `geo_paw.py`, `rig.py`, `extras.py` |
| 0:53 | The timeline, which is the story as numbers: where the head is, where it looks, focus and blinks, all as functions of time. Then the inside of the nest, and at 1:03 the footfalls and the hawk's flight. | `film.py`, `extras.py`, `geo_pile.py` |
| 1:05 | The movement: paws, arms, acorn and hawk follow that timeline. Then still pictures from the whole film, and a round of fixes. | `pawpose.py`, `rig.py`, `scene.py` |
| 1:27 | Rendering, finishing (glare, eyelids, colours, grain) and one command that builds everything. | `render.py`, `post.py`, and `make.sh` next to `src/` |
| 1:32–2:07 | A rough version of the whole film, 384 × 216 pixels and 8 frames a second, rendered in the background and checked scene by scene. | |
| 1:35 | Meanwhile the sound, computed from the same timeline, so footsteps land on the right frame. | `audio.py` |
| 2:08–3:03 | Repairs: the nest scene, the hawk at the entrance, arms that stretched too far, an encoding step that hung, a better hawk's head. Also a complete test build from an empty folder and, at the end, measurements of the render speed. | |

The code in this repository has no puddle, and its squirrel's head and body only cast a shadow.

The run was stopped by hand at 3:03, before Claude had finished. The build command already worked, but Claude was still testing a faster render setting, and its README still had a gap where the measured times should go. The full film was never rendered. Afterwards the build command was tested once more with 8 small frames and sound, and it worked.

## Look and fix

Claude can read pictures, so it checked its own work: it opened 69 pictures in three hours, nearly all of them test renders. Top row: before. Bottom row: after fixing.

![Four pairs of test pictures: bark and nest hole, paws on the acorn, the squirrel's face, the hawk's head](look-and-fix.jpg)

* **Bark:** Claude noted that "the plates look like smooth clay, the healed lip is too zigzag". It reworked the plates, the rim and the chamber behind it.
* **Grip:** "the fingers pass through the nut". It wrote a small solver that closes each finger joint until it touches the acorn.
* **Face:** the ear tufts looked like pompoms because the hairs lay flat on the ear. Claude let them point upwards, and refined the ears, eyes, nose and throat.
* **Hawk:** the head was too plain for a close-up, so it modelled a proper goshawk head.

It also found technical faults this way. Leaves came out purple because their texture files were not found. The step that encodes the film hung, which it noticed only because it tested it. Building the leaf textures took 105 seconds, and 10 after a rewrite.

## What it could not look at

* **Sound.** It cannot listen. It drew a spectrogram, measured the level of each sound in each scene, and checked for clicks and clipping.
* **Movement.** It printed the numbers of the timeline, listed the frames in which an arm would stretch too far, and calculated where acorn, paws and hawk appear in the picture.

## Why it did not lose track

* **One timeline.** Picture, finishing and sound all read the same file, so a change to the story reaches all three.
* **Small files.** Each part is its own module, and most later changes were small edits, most often to the movement, the arms and the timeline.
* **Reading its own code again.** Twice the conversation became too long and Claude Code replaced it with a summary. After the first time, Claude read its own modules again before going on.

## In numbers

| | This run | The author's run |
|---|---|---|
| Time | 3 h 3 min, without the full render | 10 h 40 min, probably with the full render, which took [about 4 hours](https://x.com/DanielZambrini/status/2135383891959775255) |
| Cost at API prices | about $28 | about $213 |
| Python code | 31 files, 6,629 lines | 28 files, 2,479 lines, but much longer ones |
| Code symbols (names, numbers, operators, texts) | about 102,600 | about 102,500 |
| Commands run, pictures opened | 219 and 69 | not known |

The author's time and cost are from his posts ([time](https://x.com/DanielZambrini/status/2135352552531108343), [cost](https://x.com/DanielZambrini/status/2135483245475320059)). The cost of this run is Claude Code's own count, at the list prices of December 2026. The code figures are for the author's first version; support for NVIDIA cards, Colab and 4K was added to this repository later.

## How close is the result?

* **Much the same:** a squirrel wakes in an oak hollow, runs over the forest floor, finds an acorn, flees from a hawk and adds the acorn to its store. Paws, fur, feathers and sound are made in similar ways.
* **Different:** the new film has a puddle in which the squirrel sees itself, a hawk that attacks, and music. The author's film has a slow-motion leap between two trees and a fisheye view. Bark, mist, leaf litter and the grip on the acorn are made in other ways.
* **Not copied:** of all code lines with 20 or more characters, only three are the same in both programs, and they are ordinary ones such as imports.

## What this does not prove

It is one run with a reconstructed prompt. It shows that a prompt this short, with the extra note above, is enough to get code for this kind of film, although only a rough version was rendered. It does not show that these were the author's words. The extra note named Blender, so the choice of Blender says nothing.
