#!/bin/sh

log() { printf "[%s] %s\n" "$(date +"%Y-%m-%d %H:%M:%S")" "$1"; }

# Start MediaMTX in the background
/mediamtx &

log "Initializing MediaMTX..."

# Wait for MediaMTX to be ready
sleep 2

log "Initializing FFMPEG Stream..."

# Start the FFMPEG Stream - H264 Video with AAC Audio and Clock Overlay
ffmpeg -hide_banner -loglevel error -re \
  -f lavfi -i "sine=frequency=${FREQ}:sample_rate=48000" \
  -f lavfi -i "testsrc=size=${VIDEO_SIZE}:rate=${FPS}" \
  -c:v libx264 -preset veryfast -tune zerolatency \
  -profile:v baseline -level 3.1 -pix_fmt yuv420p \
  -c:a aac -profile:a aac_low -ar 48000 -b:a 128k \
  -f rtsp "${RTSP_URL}"