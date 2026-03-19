#!/bin/sh

while [ $# -gt 0 ]; do
   if [[ $1 == *"--"* ]]; then
        v="${1/--/}"
        declare $v="$2"
   fi
  shift
done

export CSETEST_ENVIRONMENT="${CSETEST_ENVIRONMENT:-qa}" #qa

# Deletes previous screenshots
rm -rf ../screenshots/**
docker compose down
docker compose -f ../docker-compose-esg.yml up --abort-on-container-exit --force-recreate
docker compose down
