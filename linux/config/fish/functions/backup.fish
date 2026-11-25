function backup --description "Backups all files to ~/backup"
    if test -d ~/backup
        if read-confirm 'Backup folder exists, it will be removed before backing up. Ok?'
            rm -rf ~/backup
        else
            return 1
        end
    end

    mkdir -p ~/backup/raw

    # relative to ~/
    set to_backup \
        wayback \
        coding \
        Music \
        Documents \
        games \
        Pictures

    set excluded \
        node_modules \
        .git \
        target \
        .dart_tool \
        _opam \
        _build

    for dir in $to_backup
        rsync --archive --partial --human-readable '--exclude=*/'$excluded'*' ~/$dir ~/backup/raw 1>/dev/null
        7z a ~/backup/$dir.7z ~/backup/raw/$dir
    end
end
