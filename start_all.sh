#!/bin/bash

echo -en "\nStarting: \n"
echo -en "\t services...\n"
if ! docker compose up -d; then
    echo -en "\nCould not start the services, see the errors above.\n" >&2
    exit 1
fi
echo -en "done.\n\n## Services running:\n\n"
docker compose ps
