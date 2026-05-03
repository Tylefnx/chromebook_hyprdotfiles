#!/bin/bash
# OpenRC compatible screen rotation toggle
if pgrep -x "iio-sensor-proxy" > /dev/null; then
    pkill -x iio-sensor-proxy
else
    iio-sensor-proxy &
fi
