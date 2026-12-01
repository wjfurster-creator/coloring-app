# Coloring studio — Android app

A kids' coloring app: tap-to-fill line art, freehand brush, 12 colors, three built-in
pages (house, fish, flower), undo, clear, save — plus **Import** to color your own
line art (SVG files, or PNG/JPG images with a bucket-fill).

## The app itself
`index.html` is the entire app — one self-contained file with no dependencies.
The Android version just wraps it in a WebView (see `android/`).

**Zero-build option:** copy `index.html` to any phone and open it in Chrome.
You can also use Chrome's "Add to Home screen" so kids get an icon.

## Importing your own drawings
- Tap **Import** and choose a file.
- **SVG** (e.g. line art saved from a vector editor): every shape becomes
  tappable for fill, brush works on top.
- **PNG/JPG** (e.g. a scanned coloring page): tap any white region to
  bucket-fill it; use the brush for details.

## Building the APK
The app is fully offline (no network permissions), so no API keys are needed.

### Option A: GitHub Actions (no tools needed)
1. Push any commit to `main`, or open **Actions > Build APK > Run workflow**.
2. When the run finishes, open it and download the **coloring-app-apk**
   artifact — it contains `app-debug.apk`, ready to install on any Android
   device (allow "install from unknown sources" when prompted).

### Option B: Android Studio (local)
1. Open the `android/` folder in Android Studio.
2. Let Gradle sync, then **Build > Build APK(s)**.
3. The APK appears at `android/app/build/outputs/apk/debug/app-debug.apk`.
   Copy it to a phone via USB or cloud drive and tap to install.

## Files
- `index.html` — the complete app (also the Android WebView content)
- `android/` — Android project: WebView wrapper with file-picker support
  (needed for the Import button)
- `.github/workflows/build-apk.yml` — cloud build that produces the APK
