# yt-warper

Your own YouTube Wrapped, any time of the year.

yt-warper is a private Android app that turns your Google Takeout watch history into a dashboard and a story-style recap. You can open the recap for last month, for this year so far, or for any range you pick. It runs entirely on your phone. The release build has no internet permission, so your history never leaves the device.

Built with Flutter and Material 3.

## Download

Get the latest APK from the [Releases page](https://github.com/abderrahimlouay/yt-warpper/releases/latest).

1. Download `yt-warper-<version>-arm64-v8a.apk` on your Android phone. It needs Android 7.0 or newer and a 64-bit ARM phone, which covers nearly every phone from the last several years.
2. Open the file and allow your browser or file manager to install unknown apps when Android asks.
3. Optional: check the download against the `.sha256` file published with the release.

The app isn't on the Play Store. Updates are installed the same way, over the existing app, and your data is kept.

## Getting your history

1. Go to [Google Takeout](https://takeout.google.com), select only **YouTube and YouTube Music**, and under the formats choose **JSON** for history.
2. Download the `.zip` to your phone.
3. In yt-warper, go to **Settings → Import watch history** and choose the `.zip` (or the `watch-history.json` inside it). Importing a newer export later adds only what's new.

## What it does

- **Overview:** watch events over time, your activity rhythm by hour and weekday, and top channels.
- **Interests:** topics and categories, and how they changed over time.
- **Wrapped:** cards you tap through, each with a short explanation of how the number was computed. Any card can be shared as an image.
- **Optional on-device AI:** import an embedding model (EmbeddingGemma) or a small language model (Gemma 4 E2B) yourself, and the app uses it to find topics for vague titles. Models run on the phone through LiteRT-LM. Nothing is downloaded by the app.

Takeout records that you opened a video, not how long you watched it, so the app counts watch events and never shows a "time watched" figure.

## Building from source

See [docs/DEVELOPMENT_SETUP.md](docs/DEVELOPMENT_SETUP.md). The design and decisions behind the app are in [docs/](docs/README.md).
