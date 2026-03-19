#!/bin/bash

# Exit on error.
set -e

# Scripts/Project dirs
export PROJECT_HOME=$(dirname $([[ $0 = /* ]] && echo "$(dirname $0)" || echo "$(dirname $PWD/${0#./})"))
export SCRIPT_HOME="${PROJECT_HOME}/build-scripts"
echo $SCRIPT_HOME
echo "ROXAS_VERSION is set to '$ROXAS_VERSION'"

pushd ${PROJECT_HOME} > /dev/null

      # Makes temporary folder for teamcity agent
      mkdir screenshots
      mkdir hosted-aws

      chmod -R 777 custom
      chmod -R 777 features
      chmod -R 777 screenshots
      chmod -R 777 hosted-aws

      # Moves necessary files into folder for mounting into docker container within teamcity
      cat /home/teamcity/.aws/credentials > ./hosted-aws/credentials
      cat /home/teamcity/.aws/config > ./hosted-aws/config

      docker compose -f docker-compose-teamcity-esg.yml up --force-recreate --abort-on-container-exit
popd
