function file-parts --description "Returns a two element list of the file name and extension" --argument-names f
    string split -m1 -r . $f
end
