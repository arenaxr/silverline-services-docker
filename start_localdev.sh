#!/bin/bash

echo -en "\nStarting (Local Dev Mode): \n"
echo -en "\t services (building applauncher-runtime from ../applauncher-runtime)...\n"
if ! docker compose -f docker-compose.yaml -f docker-compose.localdev.yaml up --build -d; then
    echo -en "\nCould not build or start the services, see the errors above.\n" >&2
    exit 1
fi
echo -en "done.\n\n## Services running:\n\n"
docker compose -f docker-compose.yaml -f docker-compose.localdev.yaml ps
