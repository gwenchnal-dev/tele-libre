# Télé Libre

A free, open-source (MIT) player for free-to-air TV channels.
It displays the public [iptv-org](https://github.com/iptv-org/iptv) channel list with search, categories and countries, favourites, recent channels, full screen and a floating window.

> **Note:** the app's interface is **in French**. Need another language or a fix? Open an [issue](https://github.com/gwenchnal-dev/tele-libre/issues) and I will look into it.

Télé Libre does not host any content: streams are played from their original broadcasters. Many are restricted to one country or offline.

## Install and use

- **Mac app, one-line install (recommended):** open the *Terminal* app, paste this line and press Enter:

  ```bash
  curl -fsSL https://raw.githubusercontent.com/gwenchnal-dev/tele-libre/main/install.sh | bash
  ```

  The app is installed in Applications and launched, with no macOS warning.
- **Mac app, manual download:** download `TeleLibre-Mac.zip` from the *Releases* tab, unzip it, and drag **TeleLibre** into Applications. The app is not signed by Apple, so macOS blocks it on first launch:
  1. click **Done** (not "Move to Trash");
  2. open *System Settings → Privacy & Security*, scroll to "TeleLibre was blocked" and click **Open Anyway**.
- **Windows app (64-bit):** download `TeleLibre-Windows.zip` from the *Releases* tab, right-click → *Extract All*, then double-click `TeleLibre.exe`. Windows will show "Windows protected your PC" (unsigned app): click **More info** then **Run anyway**. Not tested on a real Windows PC.
- **In a browser:** open `index.html` (some streams will be blocked by the browser).

## Development

```bash
npm install
npx electron .      # run the app
npm run build       # build dist/TeleLibre-Mac.zip (Mac)
```

The code lives in `index.html` (interface) and `main.js` (Electron window).
For each release: add an entry at the top of `CHANGELOG` in `index.html` and bump `version` in `package.json`.

## Third-party licenses

[hls.js](https://github.com/video-dev/hls.js) (Apache-2.0), bundled as `hls.min.js`. [Electron](https://www.electronjs.org/) (MIT).
