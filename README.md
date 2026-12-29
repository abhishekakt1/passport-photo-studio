# Passport Photo Studio

Make print-ready passport photos in your browser. Photos never leave your device.

**Live app:** https://abhishekakt1.github.io/passport-photo-studio/

## Features
- Drag, scroll-zoom, rotate, flip and centre the photo
- Auto-fit and head-size check for India, UK, EU/Schengen, US and China rules
- AI background replacement (on-device)
- Print presets, including Colour Laser HQ, Home Inkjet and Photo Lab
- Mixed photos on one A4 sheet, with rows per photo
- Print, PDF or JPG at 300 DPI
- mm / cm / inch units, dark mode

## AI models
The AI models are bundled in `vendor/` and served from this site. Nothing is downloaded from outside servers, and all processing runs in the browser.

| File | Used for |
|---|---|
| `vendor/face_landmarker.task` | Auto-fit and head-size check |
| `vendor/selfie_segmenter.tflite` | Background replacement |
| `vendor/vision_bundle.mjs`, `vendor/wasm/` | MediaPipe runtime (v0.10.14) |

`fetch-model.sh` is only needed to re-download or upgrade these files. On networks that block `curl` in WSL with SSL errors, download the files on Windows instead.

## Run locally
```bash
python3 -m http.server 8000
# open http://localhost:8000
```
Open it through a local server, not by double-clicking `index.html`. Browsers block the local model files otherwise.

## Deploy
Hosted with GitHub Pages: Settings → Pages → Deploy from branch → `main` / root. Push to `main` to update.

## Disclaimer
Passport photo rules change. Check your passport office's current requirements before applying.
