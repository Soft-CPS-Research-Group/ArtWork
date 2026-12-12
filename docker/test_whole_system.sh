#!/usr/bin/env bash

docker compose ps
echo '----------'

docker images
echo '----------'

docker volume ls
echo '----------'

docker ps -a --format "table {{.Names}}\t{{.Status}}\t{{.Mounts}}"
echo '----------'

curl -i 'http://localhost:1026/ngsi-ld/v1/entities?local=true' -H 'Accept: application/ld+json'

#if [ "$(curl -s -o /dev/null -w "%{http_code}\n" http://localhost:1026/v2/entities)" = "200" ]; then
#    printf '\nAll FIWARE systems are go!\n\n'
#else
#    printf '\nHouston, we have a problem!\n\n'
#fi

printf '\n\n'

