# Rattlesnake

![Dario Amodei as a diamondback at sunset](rattlesnake.webp)

Animated parody adapted from [the still](dario-rattlesnake.png), based on [Dario Amodei’s Forbes portrait](https://www.forbes.com/profile/dario-amodei/). [Original snake](https://github.com/vjindal0112/rattlesnake/tree/main)

Eight seconds at 48 fps. [Rattle](https://github.com/anthropics/rattle/tree/3237c1496bb7566637d2bacf51c67d8c984d4e56/rattle) draws each frame. FFmpeg encodes the 1440 × 1440 MP4 and looping WebP.

## How far can it strike?

The head joint reaches **46 units left** of the fixed lower tangent at frame 148 (zero-based). The neck has 680 units to spend. The quarter-turn takes 150, the half-turn needs at least 264 to keep its radius above 84, and the return straight reserves 110. That leaves 156 for the upper straight. The two straights run in opposite directions, so the reach is 156 − 110.

Rattle checks the [motion contracts](motion/src/lib.rt) for every input. They prove conservation of length, the attainable reach limit, and preservation of distance along the neck. Diamond centers stay at 52 + 104 × index. The proof covers the integer model in tenths of a unit. The renderer uses the same library in an unproved build for floating-point geometry and SVG output.

## Build

On x86-64 Linux with AVX2, [build Rattle](https://github.com/anthropics/rattle/tree/3237c1496bb7566637d2bacf51c67d8c984d4e56/rattle#building-from-source) and install FFmpeg with librsvg, libx264 and libwebp. Point `RATTLE_DIR` at the directory containing `build/rattle` and `library/`.

With the Rattle checkout at `../rattle`, use Bazel 9.3.1 to check the proofs, then render.

```sh
bazel build //motion
RATTLE_DIR=../rattle/rattle ./render.sh
```
