# shellcheck shell=bash
# ffmpeg
MY_X265_TEST_FLAGS_PREMIUM='-c:v libx265 -preset medium -crf 23 -pix_fmt yuv420p -vf "scale=3840:2160, fps=60" -color_primaries bt470bg -colorspace bt470bg -color_range 1 -video_track_timescale 60000 -x265-params "profile=main:level-idc=5.2:no-high-tier=1" -tag:v hvc1 -c:a aac -b:a 317k -ar 48000 -ac 2 -movflags +faststart'
MY_X265_TEST_FLAGS_PREMIUM2='-c:v libx265 -preset medium -crf 23 -pix_fmt yuv420p -s 3840x2160 -r 60 -x265-params "colorprim=bt470bg:transfer=bt470bg:colormatrix=bt470bg:range=limited:profile=main:level-idc=5.2:high-tier=false" -tag:v hvc1 -c:a aac -b:a 317k -ar 48000 -ac 2 -movflags +faststart'
MY_X265_TEST_FLAGS='-c:a aac -ar 44100 -b:a 128k -c:v libx265 -preset fast -tune zerolatency -maxrate 1.8M -bufsize 3.6M -pix_fmt yuv420p -framerate 24 -g 48 -crf 28 -f mp4 -tag:v hvc1 -movflags frag_keyframe+empty_moov'
MY_X264_TEST_FLAGS='-c:a aac -ar 44100 -c:v libx264 -preset medium -tune zerolatency -maxrate 2.5M -bufsize 5M -pix_fmt yuv420p -framerate 24 -g 48 -crf 22 -f mp4 -movflags frag_keyframe+empty_moov'
MY_AV1_TEST_FLAGS_PREMIUM='-c:v libsvtav1 -preset -2 -crf 20 -pix_fmt yuv420p -vf "scale=3840:2160, fps=60" -color_primaries bt470bg -colorspace bt470bg -color_range tv -video_track_timescale 60000 -svtav1-params "tune=0:film-grain=0" -tag:v av01 -c:a aac -b:a 317k -ar 48000 -ac 2 -movflags +faststart'
MY_AV1_TEST_FLAGS='-c:a aac -ar 44100 -c:v libsvtav1 -preset 4 -crf 35 -maxrate 1M -bufsize 2M -pix_fmt yuv420p10le -framerate 24 -g 240 -f mp4 -movflags frag_keyframe+empty_moov -lad 0 -still-picture 0 -film-grain 0'
MY_AV1_TEST2_FLAGS='-c:a aac -ar 44100 -b:a 128k -c:v libsvtav1 -preset 4 -crf 35 -maxrate 1.2M -bufsize 2.4M -pix_fmt yuv420p10le -framerate 24 -g 240 -f mp4 -lad 0 -movflags frag_keyframe+empty_moov -still-picture 0 -film-grain 0 -svt-params "tune=0:hielevel=3:aq-mode=2"'
# Exported so ffmpeg wrapper scripts inherit the presets.
export MY_X265_TEST_FLAGS_PREMIUM MY_X265_TEST_FLAGS_PREMIUM2 MY_X265_TEST_FLAGS MY_X264_TEST_FLAGS MY_AV1_TEST_FLAGS_PREMIUM MY_AV1_TEST_FLAGS MY_AV1_TEST2_FLAGS
