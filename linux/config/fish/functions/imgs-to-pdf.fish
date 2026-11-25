function imgs-to-pdf --description "This works in place, will compress imgs"
    mogrify -auto-orient -strip -interlace Plane -gaussian-blur 0.05 -quality 85% $argv
    convert $argv out.pdf
end
