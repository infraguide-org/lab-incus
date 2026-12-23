#!/usr/bin/env bash
# Source: https://github.com/infraguide-org/lab-incus
# Copyright (c) 2026 infraguide.org, MIT License

set -e

# include the script from setup-sandbox
curl -sSL --proxy http://proxy.lab.nfgd.net:3128 https://nfgd.net/raw/setup-sandbox/scripts/infra/deployment.sh | bash

# routes to the external networks (floating IPs) via the router
curl -sSL --proxy http://proxy.lab.nfgd.net:3128 https://nfgd.net/raw/setup-sandbox/scripts/infra/external-routes.sh | bash


# no dialogs (debconf, needrestart) and no reading from stdin: the script itself
# comes through the pipe of "curl | bash" and must not be consumed by apt
export DEBIAN_FRONTEND=noninteractive
export NEEDRESTART_MODE=a

apt-get update

apt-get install -y    \
  ceph-common         \
  </dev/null

SYS_USER_NAME=deploy

sudo -i -u $SYS_USER_NAME bash << "AS_SYS_USER"
mkdir -p lab-incus && \
curl -sSL https://github.com/infraguide-org/lab-incus/archive/HEAD.tar.gz | \
tar -xz -C lab-incus --strip-components=1

ln -s ~/lab-incus/deploy/cephadm      ceph

cat >> ~/.profile <<"EOF"
##############################################################################
# incus

if [ -z "$VIRTUAL_ENV" -a -L ~/venv/incus_deploy ]
then
  source ~/venv/incus_deploy/bin/activate
fi

AS_SYS_USER
