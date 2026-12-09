#!/usr/bin/env bash

set -Eeuo pipefail

# Default output directory
OUTPUT_DIR="$HOME/Music/YouTube MP3s"

# Download archive to prevent duplicate downloads
ARCHIVE_FILE="$OUTPUT_DIR/downloaded.txt"

# Check dependencies
for cmd in yt-dlp ffmpeg; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo "Error: $cmd is not installed."
        exit 1
    fi
done

# Ask for playlist URL
read -rp "Enter YouTube playlist URL: " PLAYLIST_URL

if [[ -z "$PLAYLIST_URL" ]]; then
    echo "Error: No playlist URL provided."
    exit 1
fi

# Allow custom output directory
read -rp "Output directory [$OUTPUT_DIR]: " CUSTOM_DIR

if [[ -n "$CUSTOM_DIR" ]]; then
    OUTPUT_DIR="$CUSTOM_DIR"
    ARCHIVE_FILE="$OUTPUT_DIR/downloaded.txt"
fi

# Create output directory
mkdir -p "$OUTPUT_DIR"

echo
echo "Playlist URL: $PLAYLIST_URL"
echo "Output directory: $OUTPUT_DIR"
echo

# Download playlist and convert audio
yt-dlp \
    --yes-playlist \
    --ignore-errors \
    --no-overwrites \
    --download-archive "$ARCHIVE_FILE" \
    --extract-audio \
    --audio-format mp3 \
    --audio-quality 0 \
    --embed-metadata \
    --output "$OUTPUT_DIR/%(playlist_index)03d - %(title)s.%(ext)s" \
    "$PLAYLIST_URL"

echo
echo "Playlist processing complete."
echo "MP3 files saved in: $OUTPUT_DIR"
