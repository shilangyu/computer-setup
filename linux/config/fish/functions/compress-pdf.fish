function compress-pdf --description "Compresses a pdf by producing a new one with a '-compressed' suffix" --argument-names f
    set input (file-parts $f)
    gs -sDEVICE=pdfwrite -dCompatibilityLevel=1.4 -dPDFSETTINGS=/prepress -dNOPAUSE -dQUIET -dBATCH -sOutputFile=$input[1]-compressed.pdf $input[1].pdf
end
