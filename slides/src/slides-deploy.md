---
# Source: https://github.com/infraguide-org/lab-incus
# Copyright (c) 2026 infraguide.org, MIT License
title:       "Incus Workshop Slides"
order: 2
description: "Free Incus workshop slides: Deploy and operate a multi-node Incus cluster."
keywords:    "incus,private cloud,workshop,workshops,operations,troubleshooting,deployment,networking,monitoring,automation,testing"
author:      infraguide.org
backgroundImage: url(assets/background.jpg)
transition: cover
paginate: true
footer: "[infraguide.org](https://infraguide.org) | Questions or need a guided workshop? → ping@infraguide.org | [Imprint](https://infraguide.org/imprint/) · [Privacy](https://infraguide.org/privacy/)"
style: |
  footer {
    font-size: 7px;
    text-align: left;
  }
  .mermaid {
    text-align: center;
  }
  .mermaid svg {
    width:  50%;
    height: 50%;    
  }
---
<script type="module">
import mermaid from 'https://cdn.jsdelivr.net/npm/mermaid@11/dist/mermaid.esm.min.mjs';
mermaid.initialize({ startOnLoad: true, theme: 'default' });
</script>

[//]: # (Skeleton with the structure of slides-deploy.md of lab-openstack, to be filled with Incus content)
[//]: # (TODO: an Incus icon in assets/pics/incus/, it replaces assets/pics/common/icon-cloud.svg on all slides)

# Incus
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)

[//]: # (TODO: links to sources used for the slides)

---
# Targets
- Deployment
- Operations
- Networking
- Monitoring
- Troubleshooting
- Automation
- Testing

---
# Incus Distributions
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)

[//]: # (TODO: packages and distributions of Incus)
- TODO

---
# Architecture
[//]: # (TODO: picture, e.g. ![ bg right:65% 80%](assets/pics/incus/<overview>.png))

---
# Architecture
## **Cluster**
[//]: # (TODO: picture)

---
# Architecture
## **Storage**
![ bg right:30% 50%](assets/pics/common/icon-ceph.svg)
[//]: # (TODO: picture)

---
# Architecture
## **Networking**
[//]: # (TODO: picture)

---
# Users
[//]: # (TODO: logos, e.g. ![bg right:75% 80%](assets/pics/incus/logo-<user>.svg))

---
# Contributors
[//]: # (TODO: logos)

---
# Deployment Approaches
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
- TODO

---
# Deploy Incus
[//]: # (TODO: picture)

---
# Incus Network
[//]: # (TODO: picture of the Incus networks)

---
# Environment Network
[//]: # (TODO: picture of the environment, e.g. assets/full-environment.drawio.svg)

---
# Air-Gapped Environment
![bg right:50% 90%](assets/pics/common/air-gap-network-wikimedia.png)

---
# Workshop Hardware and VMs
* Hardware: TODO vCPUs, TODO GB RAM, TODO disk
* Deployment VM
* Infra VMs: registry, proxy, dns, recorder
* Incus VMs: TODO
* Ceph VMs: TODO

---
# Infrastructure
```plantuml alt="Infrastructure overview" renderer_hint="![bg right:40% 90%]"
skinparam backgroundColor transparent
!include <edgy/edgy>

cloud "Internet" as internet

$architectureFacet("Infrastructure", infrastructure) {
  $object("Registry\n(Harbor)", registry)
  $object("DNS\n(dnsmasq)", dns)
  $object("Proxy\n(squid)", proxy)
  $object("Recorder\n(ansible/ara)", recorder)
}

$productFacet("Environment", environment) {
  $organisationFacet("Incus", incus)
  $object("Deployment", deploy)
}

$flowUp(dns, internet)
$flowUp(registry, internet)
$flowUp(proxy, internet)
$flowUp(incus, registry)
$flowUp(incus, dns)
$flowUp(deploy, proxy)
$flowUp(deploy, dns)
$flowUp(deploy, recorder)
```

---
# Deployment Node
* TODO

---
# Deploy Incus
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# Prepare the deployment node                                               📋
# TODO
```

---
# Deploy Incus
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# Prepare the inventory / configuration                                     📋
# TODO
```

---
# Deploy Incus
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# Overview of the deployment commands                                       📋
# TODO
```

---
# Deploy Incus
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# Prepare the deployment                                                    📋
# TODO

# ⚠️ NOTE: this will take time
# TODO
```

---
# Deploy Incus
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# Deploy                                                                    📋
# TODO

# Post deployment steps
# TODO
```

---
# Ceph config
![bg right:30% 50%](assets/pics/common/icon-ceph.svg)

```bash
# on deployment node execute and review the output                          📋
# TODO
```

---
# Bootstrap a Test Environment
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# Create first basic test resources                                         📋
# TODO
```


---
# Access
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
<style scoped>
table, thead, tbody, tr, th, td {
  background-color: transparent !important;
  border: none !important;
}
</style>
| | |
| :--- | :--- |
| Web UI      | TODO                                    |
| CLI         | Command Line Interface                  |


Check the following files to use with CLI:
- TODO

---
# Operations
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)

---
# Service Overview
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# Review the Incus environment                                              📋
# TODO
```

---
# Replace a Cluster Member
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# 🔍 Review data stored on the node. Is there anything to back up?          📋
# TODO

# 💥 Break the node
# TODO

# 🚚 Redeploy Incus on the node from the deployment node
# TODO
```

---
# Debugging
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# 🩺 Check                                                                  📋
# TODO

# 🔍 Take a look at logs on the node
# TODO

# ⚙️ Repair if needed
# TODO

# 🩺 Check the status again and test
# TODO
```

---
# Scale-out
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
* How to scale out the cluster?

---
# Add a New Cluster Member
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# 📝 Modify the inventory, add the new node                                 📋
# TODO

# 🩺 Check the new host
# TODO

# 🚚 Deploy Incus on the new node
# TODO

# 🔌 Move an instance onto the new node
# TODO
```

---
# Remove a Cluster Member
![bg right:40% 40%](assets/pics/common/icon-cloud.svg)

```bash
# 🚧 Evacuate the node                                                      📋
# TODO

# 🩺 Verify no instances remain on the node
# TODO

# ❌ Remove the node from the cluster
# TODO
```

---
# Reboot an Incus Host
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
* How to reboot a cluster member?

---
# Reboot a Cluster Member
![bg right:40% 40%](assets/pics/common/icon-cloud.svg)
```bash
# 🩺 Check the cluster status                                               📋
# TODO

# 🚧 Prepare for reboot
# TODO

# 🔁 Now the host can be rebooted
reboot

# After reboot
# TODO

# 🩺 Check the cluster status
# TODO
```


---
# Debugging the Cluster Database
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)

```bash
# Some commands to debug cluster database errors                            📋
# TODO
```

---
# Upgrade
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)

---
# Release Model
[//]: # (TODO: picture of the release model, e.g. LTS and feature releases)

---
# Roll out the Next Release
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# 📝 Update the tooling on the deployment host                              📋
# TODO
```

---
# Roll out the Next Release
## **Configuration**
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# Update the configuration                                                  📋
# TODO

# Review the differences
# TODO
```

---
# Roll out the Next Release
## **Go**
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# 💾 Create all backups you can                                             📋
# TODO

# 🩺 Check
# TODO

# 🚚 Upgrade
# TODO
```
---
# High Availability
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
* TODO

---
# Debugging Common
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# Some useful commands for debugging                                        📋

# On each node
df -Ph
# TODO

# On deployment node
# TODO
```

---
# Backup and Recovery
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
* TODO

---
# Database Backup and Recovery
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# Create a new backup                                                       📋
# TODO

# To restore
# TODO
```
---
# Monitoring
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
<style scoped>
table, thead, tbody, tr, th, td {
  background-color: transparent !important;
  border: none !important;
}
</style>
* TODO

| | |
| :--- | :--- |
| Grafana      | TODO |
| Prometheus   | TODO |

---
# Expand / Deploy a New Service
## **Central Logging**
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# 🔌 Enable central logging                                                 📋
# TODO

# 🚚 Deploy the new service
# TODO
```

---
# Expand / Deploy a New Service
## **TODO**
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# 🔌 Enable the service                                                     📋
# TODO

# 🚚 Deploy the new service
# TODO

# 🩺 check
# TODO
```

---
# Using Incus
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)


---
# Images
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# Image sources                                                             📋
# TODO
```

---
# Images
![bg right:40% 40%](assets/pics/common/icon-cloud.svg)
```bash
# Download / import images                                                  📋
# TODO

# Check
# TODO
```

---
# Authentication / Authorization
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# Set permissions                                                           📋
PRJ_NAME=workshop
USR_NAME=workshop

# Create project
# TODO

# Create user / permissions
# TODO

# Check
# TODO
```

---
# How to authenticate with CLI
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# Prepare the CLI for the workshop user                                     📋
# TODO

# Review
# TODO
```
---
# Networking
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
* Networks:
  * TODO
* TODO

---
# Networking
## **External Network**
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)

```bash
# Create external network                                                   📋
# as admin
# TODO
```

---
# Networking
## **Project Network**
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# Create project network                                                    📋
# as workshop user in workshop project
# TODO
```

---
# Networking
## **Instances**
![bg right:50% 30%](assets/pics/common/icon-cloud.svg)
```bash
# as workshop user in workshop project
# TODO: a container and a VM
```


---
# Networking
## **How to access?**
[//]: # (TODO: picture, e.g. assets/incus/networking-how-to-access.svg)

```bash
# Prepare the testing node                                                  📋
# TODO
```

---
# Networking
## **How to access?**
![bg right:50% 30%](assets/pics/common/icon-cloud.svg)
```bash
# Make the instances reachable                                              📋
# TODO

# You should be able to connect to the instances from the testing node
ping -c 3 <IP>
ssh <USER>@<IP>
```


---
# Networking
## **Debugging**
![bg right:40% 40%](assets/pics/common/icon-cloud.svg)

```bash
# 🩺 Check instances and IPs assigned to them                               📋
# TODO

# 🩺 Check the state of the networks
# TODO
```

---
# Networking
## **Traffic Flow**
[//]: # (TODO: picture of the traffic flow)

---
# User Config with Cloud-Init
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# Create user-data.yaml                                                     📋
cat > user-data.yaml <<EOF
#cloud-config
runcmd:
  - mkdir -p /var/lib/data/test
  - echo "<h1>Hello from runcmd</h1>" > /var/lib/data/test/hello.html
write_files:
  - path:        /var/lib/data/index.html
    owner:       root:root
    permissions: '0644'
    content: |
      <h1>Hello from write_files</h1>
EOF
```

---
# User Config with Cloud-Init
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# Create a new instance with an additional volume                           📋
# TODO

# Inspect
# TODO
```
---
# User Config
## **Inspect the Created Instance**
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# Log in from testing node                                                  📋
# TODO

# within the instance
cat /var/lib/data/index.html
cat /var/lib/data/test/hello.html

cloud-init status
cloud-init status --long
```

---
# Debugging
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# 🩺 Inspect the instance                                                   📋
# TODO

# 🩺 Inspect volumes backed by Ceph
# TODO

# 🩺 Inspect network interfaces on the node
# TODO
```

---
# Block Devices
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# How many instances are running? How many volumes should we see?           📋
# TODO

# Create a new volume and attach it
# TODO

# Inspect it within the instance
lsblk

# Create some data on it
# TODO

# Take a snapshot
# TODO

# Change the data
# TODO
```
---
# Block Devices
## **Revert a Volume**
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# Restore from the snapshot                                                 📋
# TODO
```

---
# Block Devices
## **More Operations**
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
```bash
# Create a volume from an image / an image from an instance                 📋
# TODO
```

---
# Resource Segregation
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
- Projects
- TODO

---
# Cluster Groups
![bg right:30% 50%](assets/pics/common/icon-cloud.svg)
* TODO

---
# Cluster Groups
![bg right:50% 30%](assets/pics/common/icon-cloud.svg)
```bash
# Group the cluster members                                                 📋
# TODO
```

---
# Links
- [Incus - Docs](https://linuxcontainers.org/incus/docs/main/)
- TODO
<br/>
- [Incus - Web UI](TODO)

---
# Links
- [Cloud-Init - Docs](https://docs.cloud-init.io/en/latest/reference/examples.html)
<br/>
- [Harbor - Registry](http://registry.lab.nfgd.net/)

---

# Feedback and contributions

Found an error or want to contribute? Open a PR on [GitHub](https://github.com/infraguide-org/lab-incus/tree/main).

More labs and cheat sheets: [infraguide.org](https://infraguide.org)

Questions or ideas: ping@infraguide.org
