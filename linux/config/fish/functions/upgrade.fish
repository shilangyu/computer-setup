function upgrade --description "Full system upgrade. Linux package manager as well as language specific package managers."
    rustup update
    for crate in (cargo install --list | rg ' v\\d.+:' -r '')
        RUSTFLAGS='-C target-cpu=native' cargo install $crate --locked
    end
end
