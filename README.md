# Passport Photo Studio

Make print-ready passport photos in your browser. Photos never leave your device.

## Features
- Drag, scroll-zoom, rotate, flip and centre the photo
- Auto-fit and head-size check for India, UK, EU/Schengen, US and China rules
- AI background replacement (on-device)
- Print presets, including Colour Laser HQ, Home Inkjet and Photo Lab
- Mixed photos on one A4 sheet, with rows per photo
- Print, PDF or JPG at 300 DPI
- mm / cm / inch units, dark mode

## Run locally
```bash
python3 -m http.server 8000
# open http://localhost:8000
```

## Offline AI models (optional)
```bash
bash fetch-model.sh   # downloads models into vendor/
```
Commit `vendor/` so the hosted site doesn't depend on Google's or jsDelivr's servers.

## Deploy
Hosted with GitHub Pages: Settings → Pages → Deploy from branch → `main` / root.

## Disclaimer
Passport photo rules change. Check your passport office's current requirements before applying.
