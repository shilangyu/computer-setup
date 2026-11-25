function vid-length --description "Prints the length of a video" --argument-names f
    mediainfo --Inform="Video;%Duration/String3%" $f
end
