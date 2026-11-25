set -x XDG_DATA_HOME $HOME/.local/share
set -x XDG_CONFIG_HOME $HOME/.config
set -x XDG_STATE_HOME $HOME/.local/state
set -x XDG_CACHE_HOME $HOME/.cache

# fix rude apps adding stuff to my $HOME
set -x ANDROID_HOME $XDG_DATA_HOME/android
set -x CARGO_HOME $XDG_DATA_HOME/cargo
set -x RUSTUP_HOME $XDG_DATA_HOME/rustup
set -x JUPYTER_CONFIG_DIR $XDG_CONFIG_HOME/jupyter
set -x GEM_HOME $XDG_DATA_HOME/gem
set -x BUNDLE_USER_CONFIG $XDG_CONFIG_HOME/bundle
set -x BUNDLE_USER_CACHE $XDG_CACHE_HOME/bundle
set -x BUNDLE_USER_PLUGIN $XDG_DATA_HOME/bundle
set -x NUGET_PACKAGES $XDG_CACHE_HOME/NuGetPackages
set -x OPAMROOT $XDG_DATA_HOME/opam
set -x GRADLE_USER_HOME $XDG_DATA_HOME/gradle
set -x GOPATH $XDG_DATA_HOME/go
set -x DOCKER_CONFIG $XDG_CONFIG_HOME/docker
set -x JULIA_DEPOT_PATH $XDG_DATA_HOME/julia ""$JULIA_DEPOT_PATH
set -x IPYTHONDIR $XDG_CONFIG_HOME/ipython
set -x PUB_CACHE $XDG_CACHE_HOME/pub-cache

set fish_user_paths "$XDG_CACHE_HOME/pub-cache/bin" "$HOME/fvm/default/bin" "$HOME/.local/bin" "$GOPATH/bin" "$CARGO_HOME/bin" "$HOME/.elan/bin" $fish_user_paths

set -x EDITOR nvim
set -x VISUAL code
set -x JULIA_NUM_THREADS (nproc)

# start tmux session, which will replace the current process completely
if status is-interactive
    and not set -q TMUX
    exec tmux
end

function fish_greeting
    # intentionally left blank
end

function fish_user_key_bindings
    set -g fish_key_bindings fish_vi_key_bindings

    bind --mode insert alt-backspace backward-kill-path-component
    bind --mode insert alt-b 'tmux new-window btm'
end

if status --is-interactive
    abbr -g gp 'git push'
    abbr -g gpl 'git pull'
    abbr -g gcl --set-cursor 'git clone ssh://git@github.com/%'
    abbr -g gs 'git status'
    abbr -g gc --set-cursor 'git commit -m "%"'
    abbr -g gch 'git checkout'
    abbr -g gl 'git log --decorate --graph --oneline'

    abbr -g c 'code .'
    abbr -g n 'nvim .'

    abbr -g scb 'xclip -sel clip'
    abbr -g gcb 'xclip -o'
    abbr -g fcb 'xclip -selection clipboard -t image/png -o >'

    abbr -g ls 'ls -A'
    abbr -g la 'ls -lAh'
    abbr -g o open
    abbr -g exe 'chmod +x'
    abbr -g mkdir 'mkdir -p'
    abbr -g mv 'mv -i'

    abbr -g tb 'nc termbin.com 9999 | xclip -sel clip'

    abbr -g dua 'dua -f binary'

    abbr -g fd 'fd -HI'

    abbr -g rg --set-cursor "rg --json -i % | delta"

    abbr -g dl --set-cursor "yt-dlp '%'"

    abbr -g rsync 'rsync -Ph'

    abbr -g tokei 'tokei --num-format underscores'

    abbr -g croc 'croc --yes'
    abbr -g matrix 'cmatrix -b -s'

    # aliases
    alias ls lsd
    alias cat bat
end

function update-mirrors
    sudo cp /etc/pacman.d/mirrorlist /etc/pacman.d/mirrorlist.bak
    sudo reflector -f 12 -l 10 -n 12 --sort rate --save /etc/pacman.d/mirrorlist
end


zoxide init fish | source
starship init fish | source
