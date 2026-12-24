#!/usr/bin/env bash
# Prepares a fresh Colab VM (Ubuntu x86_64, NVIDIA GPU) for the film. Safe to run again.
set -euo pipefail
cd /content; V=5.1.2; T=blender-$V-linux-x64
if [ ! -x /content/$T/blender ]; then
  curl -fsSLO https://download.blender.org/release/Blender5.1/$T.tar.xz
  curl -fsSL https://download.blender.org/release/Blender5.1/blender-$V.sha256 | grep " $T.tar.xz\$" | sha256sum -c -
  tar -xJf $T.tar.xz; rm $T.tar.xz
fi
apt-get install -y -qq libxi6 libxxf86vm1 libxfixes3 libxrender1 libxkbcommon0 libsm6 libgl1 libegl1 >/dev/null
python3 -m pip install -q numpy scipy numba opencv-python-headless OpenEXR scikit-image
/content/$T/blender --version | head -1
python3 -c "import numpy, scipy, numba, cv2, OpenEXR, skimage; print('python ok', numpy.__version__, numba.__version__, cv2.__version__)"
nvidia-smi --query-gpu=name,memory.total,driver_version --format=csv,noheader; nproc; free -g | sed -n 2p; df -h /content | tail -1
