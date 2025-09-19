#Start stream from file

ffmpeg -re -stream_loop -1 -i ./PICT0083.AVI -c:v libx264 -preset ultrafast -tune zerolatency -c:a libopus -f rtsp -rtsp_transport tcp rtsp://username:userpass@localhost:8554/mystream

ffmpeg -re -stream_loop -1 -i http://192.168.31.31:8889/cam -c:v libx264 -preset ultrafast -tune zerolatency -c:a libopus -f rtsp -rtsp_transport tcp rtsp://username:userpass@localhost:8554/mystream

docker run --rm -it restreamio/gstreamer:2025-08-06T09-03-14Z-prod sh