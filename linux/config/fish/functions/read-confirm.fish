function read-confirm --description "asks for [y/n]"
    while true
        read -l -P $argv[1]' [y/n] ' confirm

        switch $confirm
            case Y y
                return 0
            case N n
                return 1
        end
    end
end
