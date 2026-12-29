#!/usr/bin/env bash
# Downloads the background-removal model + runtime into ./vendor for offline use.
set -euo pipefail
cd "$(dirname "$0")"
V=0.10.14
CDN="https://cdn.jsdelivr.net/npm/@mediapipe/tasks-vision@$V"
mkdir -p vendor/wasm
curl -fL -o vendor/vision_bundle.mjs "$CDN/vision_bundle.mjs"
for f in vision_wasm_internal.js vision_wasm_internal.wasm vision_wasm_nosimd_internal.js vision_wasm_nosimd_internal.wasm; do
  curl -fL -o "vendor/wasm/$f" "$CDN/wasm/$f"
done
curl -fL -o vendor/selfie_segmenter.tflite \
  "https://storage.googleapis.com/mediapipe-models/image_segmenter/selfie_segmenter/float16/latest/selfie_segmenter.tflite"
curl -fL -o vendor/face_landmarker.task \
  "https://storage.googleapis.com/mediapipe-models/face_landmarker/face_landmarker/float16/1/face_landmarker.task"
ls -la vendor vendor/wasm
echo "Done. Commit the vendor/ folder so GitHub Pages serves it."
