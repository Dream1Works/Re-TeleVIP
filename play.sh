adb shell input tap 600 488; sleep 0.6
adb shell dumpsys audio | sed -n '/playback activity/,/^$/p' | grep -i "u/pid:10200\|10200" | head -5
echo "-- player state:"; adb shell dumpsys audio | grep -E "AudioPlaybackConfiguration.*u/pid:10200" | grep -o "state:[a-z]*\|usage=[A-Z_]*" | sort | uniq -c
sh ../d.sh | grep -i "pause\|play\|faisal" | head -6
