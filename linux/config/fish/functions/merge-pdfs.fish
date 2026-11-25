function merge-pdfs --description "Merges all given PDFs into one, in order"
    qpdf --empty --pages $argv -- out.pdf
end
