# Start from the mediamtx image with ffmpeg included
FROM bluenviron/mediamtx:latest-ffmpeg

ENV MTX_RTSP=yes \
    MTX_WEBRTC=no \
    MTX_RTMP=no \
    MTX_HLS=no \
    MTX_SRT=no \
    VIDEO_SIZE=640x480 \
    FPS=10 \
    FREQ=100 \
    RTSP_URL=rtsp://localhost:8554/test

# Copy your media files into the container
COPY data /data

# Copy the start script into the container
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# # Use the start script as the entry point
ENTRYPOINT ["/entrypoint.sh"]
