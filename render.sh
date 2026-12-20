#!/bin/sh
set -eu
cd "$(dirname "$0")"

rt=${RATTLE_DIR:-../rattle/rattle}
lib=$rt/library
work=$(mktemp -d .render.XXXXXXXX)
trap 'rm -rf "$work"' EXIT

"$rt/build/rattle" build --unproved --crate-name snake --output "$work/snake" \
    --library-crates core,os,access,heap,global,alloc,std \
    "core=$lib/core/src/lib.rt" \
    "os=$lib/os/src/lib.rt,core" \
    "access=$lib/access/src/lib.rt,core,os" \
    "heap=$lib/heap/src/lib.rt,core,access,os" \
    "global=$lib/global/src/lib.rt,core" \
    "alloc=$lib/alloc/src/lib.rt,core,global" \
    "std=$lib/std/src/lib.rt,core,access,alloc,global,heap,os" \
    motion=motion/src/lib.rt,core \
    snake=src/main.rt,core,std,motion

base64 -w 0 src/dario.png > "$work/portrait.b64"
(cd "$work" && ./snake)
ffmpeg -v error -framerate 48 -i "$work/frame%d.svg" \
    -vf 'format=yuv420p,noise=c0s=9:c0f=u' -c:v libx264 -crf 16 -movflags +faststart "$work/rattlesnake.mp4" \
    -vf 'scale=600:600:flags=lanczos' -c:v libwebp_anim -quality 75 -loop 0 "$work/rattlesnake.webp"
mv "$work/rattlesnake.mp4" "$work/rattlesnake.webp" .
