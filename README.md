# Squirrel View

`squirrel_view.mp4` is a 30-second, 1920 × 1080, 30 fps film: an oak wood seen through the eyes of a red squirrel.

Everything in it is made by the code in `src/`. There are no photos, scans, downloaded models, stock sounds or generative video/image models.

Its author, Daniel Zambrini, says Claude Opus 5.6 wrote it from a single prompt. [PROMPT.md](PROMPT.md) has a reconstruction of that prompt, and [How Claude Code wrote the code](docs/how-claude-code-wrote-it.md) follows, step by step, a second run made with it. The original run has no public log.

## What happens

| Time | |
|---|---|
| 0.0 | Eyelids open inside a tree hollow, a sniff, paws on the rim, out through the hole |
| 3.6 | Run along a mossy limb to its tip |
| 8.0 | Look down, judge the distance, crouch |
| 9.6 | The leap, in slow motion, and the landing |
| 12.8 | Down a trunk, across the forest floor, over a log |
| 17.3 | An acorn: sniffed, picked up and turned in the paws |
| 21.3 | A hawk's shadow, a look up, and the sprint home |
| 26.0 | Up the oak, into the hollow, the acorn joins the hoard |
| 28.2 | One last look out, and the eyes close |

## How it is made

1. **Assets**: Python/NumPy scripts write the oak bark, leaves with veins, trees, moss, ferns, mushrooms, acorns, litter and the furred paws as meshes, hair curves and textures.
2. **Performance**: `film.py` bakes the squirrel's 30 seconds: eye path, gaze, focus, pupil, eyelids, footfalls and the acorn.
3. **Picture**: Blender's Cycles path tracer renders each frame from that eye with a 100° fisheye lens, depth of field, motion blur and a physical sky. Output is linear EXR.
4. **Finish**: `post.py` averages out render noise along the known camera path, then adds the light shafts, dust in the air, glare, eyelids, tone curve and grain.
5. **Sound**: `audio.py` synthesises the whole track from the same baked performance, so every footfall lands on its frame.

## Rebuild

`./make.sh` runs every step in order and overwrites `squirrel_view.mp4`. It needs Blender 5.1, ffmpeg and Python 3.13 with NumPy, SciPy, Numba, OpenCV, OpenEXR and scikit-image. Set `PY` to that Python if it is not the default `python3`, and `BLENDER` to Blender's path if it is not on the `PATH`. It renders with Metal on a Mac, and with OptiX or else CUDA on an NVIDIA GPU; `CYCLES_DEVICE=CUDA` forces one of them.

The picture takes about 16 seconds a frame on an M3 Pro, roughly 4 hours in all. It can be stopped and started again: finished frames are kept in `build/`. Delete that folder to start from nothing. `./make.sh 6` starts at step 6 of the script, the finishing, and leaves the earlier ones alone.

`FILM_SCALE=2 ./make.sh 5` renders the same film in 3840 × 2160 to `squirrel_view_2x.mp4`, next to the 1080p one. It has four times the pixels, so it takes about four times as long. Blur, glare, dust and grain are given in 1080p pixels and grow with the picture, so the look stays the same.

In long runs on this Mac, Cycles sometimes drew the squirrel's limbs as black shapes. I did not find the cause; the GPU running short of memory is my best guess. So `render.py` renders at most 50 frames per Blender process and checks every frame for black holes. If it finds one, it throws that run away and `make.sh` starts it again.

In a rebuild the acorns and the straw in the hollow lie a little differently, because this film's pile was made before my last changes to the hollow and the acorn.

### On Google Colab

blender.org has no Linux build of Blender 5.1 for ARM, so on an ARM machine, or without a GPU, the picture can be rendered on Colab. On an L4 (OptiX) a frame takes about 8 seconds, half the time of the M3 Pro. With the [`colab` CLI](https://pypi.org/project/google-colab-cli/) signed in, and steps 1 to 4 of `make.sh` done here except for `sunmap.py`:

```bash
colab new -s film --gpu L4
colab/push.sh film                                                        # code, textures, geometry, track, tone curve
colab ssh -s film -- bash /content/squirrel/colab/setup.sh                # Blender 5.1.2 and the Python packages
colab ssh -s film -- 'mkdir -p /content/squirrel/build/log; nohup setsid bash /content/squirrel/colab/render.sh > /content/squirrel/build/log/render.log 2>&1 < /dev/null &'
colab/pull.sh film                                                        # brings frames to build/exr until the render has ended
colab stop -s film
```

For 4K, put `FILM_SCALE=2` in front of `bash /content/squirrel/colab/render.sh` (as `env FILM_SCALE=2`) and of `colab/pull.sh`. Then `./make.sh 6` turns the frames into the film.

`render.sh` skips finished frames, so after a lost session the same commands go on where it stopped, once `build/exr` has been copied to the new one. A Colab runtime accepts only one SSH connection at a time: close `pull.sh` before opening another.

Only source code is included. Run the build locally to generate the assets, frames, audio and final video.

## License

This project is licensed under the [MIT License](LICENSE).
