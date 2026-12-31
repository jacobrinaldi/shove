# shove

Convert video files between MP4 and MOV. No re-encoding, no quality loss, no thinking.

## Install

### macOS / Linux

    curl -sL https://raw.githubusercontent.com/jacobrinaldi/shove/main/install.sh | bash

### Requirements

- ffmpeg on your PATH
  - macOS: `brew install ffmpeg`
  - Debian/Ubuntu: `sudo apt install ffmpeg`
  - Fedora: `sudo dnf install ffmpeg`
  - Windows (WSL): `sudo apt install ffmpeg`

## Usage

    shove <file> <format>

| Argument | Description |
|----------|-------------|
| `<file>` | Full path to the input video |
| `<format>` | Target format: `mp4` or `mov` |

### Examples

    shove ~/Desktop/recording.mov mp4
    shove /home/user/videos/clip.mp4 mov

Output is saved to your Downloads folder with the same name and the new extension.

## How it works

Uses `ffmpeg -c copy` — a pure container remux. No re-encoding, so it's instant and lossless.

## Limitations

- Some file types won't work due to my bad code
- Input must already use compatible codecs (H.264, HEVC, AAC, etc.)
- Will fail on WebM, AVI, or other non-compatible inputs

## License

MIT