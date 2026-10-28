adb shell "date +'%m-%d %H:%M:%S'" > ../mark
adb shell input tap $1 $2; sleep 0.6
adb shell dumpsys audio | grep -E "AudioPlaybackConfiguration.*u/pid:10200" | grep -o "state:[a-z]*" | sort | uniq -c
sh ../d.sh | grep -i "pause\|music\|voice\|audio player" | head -6
sleep 2; adb logcat -d -T "$(tr -d '\r' < ../mark).000" | grep -iE "TeleVip|AndroidRuntime|FATAL|ExoPlayer|VideoPlayer|state=PLAYING|state=ERROR" | grep -v "uid 2000" | cut -c1-220 | head -8
