#!/bin/bash

# Script to stream video file using GStreamer
# Make sure GStreamer container is running first: docker compose up -d

VIDEO_FILE="./video/PICT0083.AVI"
UDP_PORT="5004"

echo "Starting GStreamer video stream..."
echo "Video file: $VIDEO_FILE"
echo "UDP port: $UDP_PORT"
echo ""
echo "To view the stream, you can use:"
echo "  gst-launch-1.0 udpsrc port=$UDP_PORT ! application/x-rtp,encoding-name=H264,payload=96 ! rtph264depay ! h264parse ! avdec_h264 ! videoconvert ! autovideosink"
echo ""

# Stream the video file using GStreamer
gst-launch-1.0 -v \
    filesrc location="$VIDEO_FILE" ! \
    decodebin ! \
    videoconvert ! \
    x264enc tune=zerolatency bitrate=2000 ! \
    rtph264pay ! \
    udpsink host=localhost port=$UDP_PORT
