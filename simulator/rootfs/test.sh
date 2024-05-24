#!/bin/bash
set -x

ARGS="$@"

VIDEO_SRC="${VIDEO_SRC:-FourPeople.mjpeg}"

# start selenium grid in background
./opt/bin/entry_point.sh &
sleep 2

CNT=0
DURATION=600s
# join meeting for DURATION, then exit and join new meeting
while true :
do
    (( CNT++ ))
    # start bw simulator in background
    if [ "$RUN_MODE" == "test" ]; then
        python3 test.py eth0 "$CNT" "$TARGET_LOSS" "$TEST_DIR" > bw_sim.log 2>&1 &
    else
        echo "RUN_MODE not set, exit ..."
        exit
    fi
    TARGET_PID=$!
    echo $TARGET_PID

    echo "current meeting room is ${URL}_${CNT}" > ./meeting_room.txt
    timeout $DURATION google-chrome --headless --disable-gpu --no-sandbox --ignore-certificate-errors --window-size=1920,1080 \
        --use-fake-ui-for-media-stream --use-fake-device-for-media-stream \
        --disable-plugins --mute-audio --disable-infobars \
        --autoplay-policy=no-user-gesture-required \
        --use-file-for-fake-video-capture=$RESOURCES_DIR/$VIDEO_SRC \
        ----use-file-for-fake-audio-capture=$RESOURCES_DIR/fakeAudioStream.wav \
        --remote-debugging-port=9222 ${URL}_${CNT}

    kill -9 $TARGET_PID
    sleep 1

    if [ $CNT -eq 3 ]; then
        break
    fi
done
