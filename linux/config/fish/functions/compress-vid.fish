function compress-vid --description "Compresses the video and turns into mp4. The new file has a '-compressed' suffix" --argument-names f
    set input (file-parts $f)
    ffmpeg -i $f $input[1]-compressed.mp4
end
