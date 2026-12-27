#!/bin/sh
# Run from the repository root before serving the static files.
set -eu
archive=$(mktemp)
trap 'rm -f "$archive"' EXIT
mkdir -p vision
curl -fsSL https://registry.npmjs.org/@mediapipe/tasks-vision/-/tasks-vision-0.10.22-rc.20250304.tgz -o "$archive"
tar -xzf "$archive" -C vision --strip-components=1 package/vision_bundle.mjs package/wasm
mv vision/vision_bundle.mjs vision/vision_bundle.js
curl -fsSL https://storage.googleapis.com/mediapipe-models/image_classifier/efficientnet_lite0/int8/1/efficientnet_lite0.tflite -o vision/food.tflite
chmod 644 vision/vision_bundle.js vision/wasm/*.js vision/wasm/*.wasm vision/food.tflite
