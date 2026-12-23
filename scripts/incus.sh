#!/usr/bin/env bash
# Source: https://github.com/infraguide-org/lab-incus
# Copyright (c) 2026 infraguide.org, MIT License

set -e

# no dialogs (debconf, needrestart) and no reading from stdin: the script itself
# comes through the pipe of "curl | bash" and must not be consumed by apt
export DEBIAN_FRONTEND=noninteractive
export NEEDRESTART_MODE=a

apt-get update

apt-get install -y    \
  ceph-common         \
  openvswitch-common  \
  openvswitch-switch  \
  python3-openvswitch \
  </dev/null

cat > /etc/ceph/ceph.conf <<EOF
[global]
        fsid = 1959570b-e2e3-4017-a5dc-c7606c5068fd
        mon_host = [v2:10.20.21.128:3300/0,v1:10.20.21.128:6789/0] [v2:10.20.21.129:3300/0,v1:10.20.21.129:6789/0] [v2:10.20.21.130:3300/0,v1:10.20.21.130:6789/0]
EOF

cat > /etc/ceph/ceph.client.compute.keyring <<EOF
[client.compute]
        key = AQCvB/JpqAKsLRAAJHTMBMMNpIwD9DbOFx4e/g==
EOF

chmod 600 /etc/ceph/ceph.conf
chmod 600 /etc/ceph/ceph.client.compute.keyring


cat > /etc/netplan/80-external-networks.yaml <<EOF
network:
  version: 2
  ethernets:
    pblc1:
      link-local: []
    xtrn0:
      link-local: []
  bridges:
    brxtrn0:
      interfaces:
        - xtrn0
      openvswitch: {}
    brpblc1:
      interfaces:
        - pblc1
      openvswitch: {}
EOF
chmod 600 /etc/netplan/80-external-networks.yaml

# FIXME: eth1/mgmt is used
cat >  /etc/netplan/90-uplink-routing.yaml <<EOF
network:
  version: 2
  ethernets:
    eth1:
      routes:
        - to: default
          via: 10.14.0.1
          table: 100
      routing-policy:
        - from: 172.18.20.0/24
          table: 100
          priority: 32767
EOF
chmod 600 /etc/netplan/90-uplink-routing.yaml

netplan apply
