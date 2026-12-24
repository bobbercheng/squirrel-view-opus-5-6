#!/usr/bin/env bash
# Rebuilds the film from nothing but the code in src/.  usage: make.sh [STEP], to start at one of the numbered steps when the earlier ones are done
# Needs: Blender 5.1 (as "blender", or its path in $BLENDER), ffmpeg, and a Python 3 with numpy scipy numba opencv-python OpenEXR scikit-image (path in $PY).
# FILM_SCALE=2 renders 3840 x 2160 next to the 1080p film, about four times the work. JOBS: finishing processes (5), each needs about 1 GB, or 4 GB in 4K.
set -e
cd "$(dirname "$0")/src"; B=../build; PY=${PY:-python3}; BLENDER=${BLENDER:-blender}; export CYCLES_METAL_GROW_PERCENT=0 FILM_SCALE=${FILM_SCALE:-1}
FROM=${1:-1}; X=; LEVEL=4.2; if (( FILM_SCALE > 1 )); then X=_${FILM_SCALE}x; LEVEL=5.1; fi
mkdir -p $B/tex $B/geo $B/exr$X $B/frames$X
B=$(cd $B && pwd)

# 1. textures: bark, oak leaves in eight ages, humus
if (( FROM <= 1 )); then
$PY tex_bark.py $B/tex
$PY tex_leaf.py $B/tex
fi

# 2. geometry: hero oak, trees and twigs, forest-floor kit, forelimb with fur roots, nest with acorn cache (rigid bodies)
if (( FROM <= 2 )); then
$PY geo_hero.py  $B/tex $B/geo trunk limb land cavity
$PY geo_trees.py $B/geo oakA oakB oakC under under2 br0 br1 br2 sprays
$PY geo_floor.py $B/tex $B/geo ground litter fern sorrel moss shroom acorn twigs crumbs
$PY geo_paw.py   $B/geo
"$BLENDER" -b --python-exit-code 1 -P geo_pile.py -- 17 11
mv $B/geo/nest_17.npz $B/geo/nest.npz
fi

# 3. the squirrel: 30 s of eye path, gaze, focus, exposure, blinks, footfalls
if (( FROM <= 3 )); then $PY film.py $B; fi

# 4. tone curve, and the shape of the sunbeam that enters the hollow
if (( FROM <= 4 )); then
"$BLENDER" -b --factory-startup --python-exit-code 1 -P lut.py -- $B/agx.npz
"$BLENDER" -b --python-exit-code 1 -P sunmap.py
fi

# 5. picture (hours; can be stopped and resumed)
#    Blender renders 50 frames per process and ends with status 3 while there is more to do
if (( FROM <= 5 )); then
for n in {1..60}; do s=0; "$BLENDER" -b --python-exit-code 1 -P render.py -- $B/exr$X 0 899 0 0 || s=$?; (( s == 3 )) || break; done
(( s == 0 ))
fi

# 6. finishing, sound, film
$PY post.py $B/exr$X $B/frames$X 0 899 1 ${JOBS:-5}
$PY audio.py $B/audio.wav
ffmpeg -y -framerate 30 -i $B/frames$X/p%04d.png -i $B/audio.wav -frames:v 900 -t 30 \
  -vf "scale=out_color_matrix=bt709:out_range=tv,format=yuv420p,setsar=1,setparams=color_primaries=bt709:color_trc=bt709:colorspace=bt709:range=tv" \
  -c:v libx264 -preset slow -crf 19 -profile:v high -level $LEVEL -c:a aac -b:a 320k -movflags +faststart ../squirrel_view$X.mp4
