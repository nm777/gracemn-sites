#!/usr/bin/env bash

DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"

control() {
    COMPOSE_DIR=$1
    shift
    HERE=`pwd`

    cd $DIR/$COMPOSE_DIR
    docker compose "$@"

    cd $HERE
}

# Send a docker compose command
control sites/members "$@"
control sites/gracemn "$@"
