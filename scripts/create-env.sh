#!/usr/bin/env bash
# Source: https://github.com/infraguide-org/lab-incus
# Copyright (c) 2026 infraguide.org, MIT License
#
# create-env of setup-sandbox (the default), with the settings of this lab:
# fetches the configs of the lab and of its dependencies (conf/meta.yaml)
# and builds their hosts. Run as root after the nfgd.net/setup/sandbox script.
set -euo pipefail

LAB_NAME="lab-incus"
NFGD_HOME="/infraguide/setup-sandbox"

source "$NFGD_HOME/scripts/create-env"

##############################################################################
# ssh keys of the sandbox for the host that deploys the lab, once it is up
wait_for_ssh deployment
scp ~/.ssh/id_* deployment:/home/deploy/.ssh/
