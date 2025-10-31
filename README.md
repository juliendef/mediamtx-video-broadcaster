# MediaMTX Video Broadcaster

This service provides a simple video broadcaster using Docker. By default, it streams an RTSP feed generated from an `ffmpeg` test pattern with a clock overlay.

## Quick Start

Build the Docker image:

```sh
docker build -t video-broadcaster .
```

Run the container:
```sh
docker run --rm -it -p 8554:8554 --name video-broadcaster video-broadcaster
```

Play the RTSP stream locally:
```sh
ffplay -rtsp_transport tcp rtsp://localhost:8554/test
```

## Environment Variables

You can adjust the broadcaster's behavior using the following environment variables:

| Variable   | Description                      | Default                    |
|------------|----------------------------------|----------------------------|
| MTX_RTSP   | Enable RTSP streaming (yes/no)   | yes                        |
| MTX_WEBRTC | Enable WebRTC streaming (yes/no) | no                         |
| MTX_RTMP   | Enable RTMP streaming (yes/no)   | no                         |
| MTX_HLS    | Enable HLS streaming (yes/no)    | no                         |
| MTX_SRT    | Enable SRT streaming (yes/no)    | no                         |
| VIDEO_SIZE | Video resolution (e.g., 640x480) | 640x480                    |
| FPS        | Frames per second                | 25                         |
| FREQ       | Frequency of the test pattern    | 240                        |
| RTSP_URL   | RTSP stream URL                  | rtsp://localhost:8554/test |
