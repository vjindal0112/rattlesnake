# Rattlesnake

![A diamondback coils and rattles at sunset](rattlesnake.webp)

Eight seconds at 48 fps. [Rattle](https://github.com/anthropics/rattle/tree/3237c1496bb7566637d2bacf51c67d8c984d4e56/rattle) draws each frame. FFmpeg encodes the 1440 × 1440 MP4 and looping WebP.

On x86-64 Linux with AVX2, [build Rattle](https://github.com/anthropics/rattle/tree/3237c1496bb7566637d2bacf51c67d8c984d4e56/rattle#building-from-source) and install FFmpeg with librsvg, libx264 and libwebp. Point `RATTLE_DIR` at the directory containing `build/rattle` and `library/`.

```sh
RATTLE_DIR=../rattle/rattle ./render.sh
```
