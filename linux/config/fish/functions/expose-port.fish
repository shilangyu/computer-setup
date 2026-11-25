function expose-port --description "Exposes local network" --argument-names local_port
    while true
        ssh -R "80:localhost:"$local_port serveo.net
        sleep 1
    end
end
