<div align="center">

<img src="assets/wheezy_logo.png" align="center"  height="250px"/>

# Home-Ops using Infrastructure as Code

[![Kubernetes](https://img.shields.io/badge/Kubernetes-gray?style=for-the-badge&logo=kubernetes&logoColor=white)](https://kubernetes.io/)&nbsp;&nbsp;
[![Proxmox](https://img.shields.io/badge/Proxmox-gray?style=for-the-badge&logo=proxmox&logoColor=white)](https://www.proxmox.com/)&nbsp;&nbsp;
[![Terraform](https://img.shields.io/badge/Terraform-gray?style=for-the-badge&logo=terraform&logoColor=white)](https://www.terraform.io/)&nbsp;&nbsp;
[![Talos](https://img.shields.io/badge/Talos-gray?style=for-the-badge&logo=talos&logoColor=white)](https://www.talos.dev/)&nbsp;&nbsp;
[![Flux](https://img.shields.io/badge/Flux-gray?style=for-the-badge&logo=flux&logoColor=white)](https://fluxcd.io)&nbsp;&nbsp;

</div>

## Overview

This repository is my home Kubernetes cluster in a declarative state. [Terraform](https://www.terraform.io/) provisions VM's on [Proxmox](https://www.proxmox.com/) for [Talos](https://www.talos.dev/) control plane and worker nodes. [Flux](https://github.com/fluxcd/flux2) watches the [kubernetes](./kubernetes/) folder and will make the changes to the cluster based on the YAML manifests.

## Infrastructure

### 1. Cluster Hardware

| Name      | OS        | Processor | Memory    | OS Storage | Other Storage | GPU |
| --------- | --------- | --------- | --------- | --------- | --------- | --------- |
| pve-prod-1 | Proxmox | Intel Core i9-12900K       | 64 GB  | 2 x 1 TB | Longhorn - 1 TB |                             |
| pve-prod-2 | Proxmox | Intel Core i7-8700K        | 48 GB  | 500 GB   | Longhorn - 1 TB |                             |
| pve-prod-3 | Proxmox | Intel Core i5-14600K       | 64 GB  | 2 TB     | Longhorn - 1 TB |                             |
| pve-prod-4 | Proxmox | AMD Threadripper 3945WX    | 128 GB | 500 GB   | 500 GB          | RTX 4090, (2) RTX 5060 ti   |

### 2. Compute Layer

| Name        | Description | Processor Allocation | Memory Allocation | Storage Allocation |
| ----------- | ----------- | ----------- | ----------- | ----------- |
| talos-controller-01 | Kubernetes Control Plane Node | 2 Cores  | 6 GB  | 20 GB  |
| talos-controller-02 | Kubernetes Control Plane Node | 2 Cores  | 6 GB  | 20 GB  |
| talos-controller-03 | Kubernetes Control Plane Node | 2 Cores  | 6 GB  | 20 GB  |
| talos-worker-01     | Kubernetes Worker Node        | 12 Cores | 24 GB | 200 GB |
| talos-worker-02     | Kubernetes Worker Node        | 12 Cores | 24 GB | 200 GB |
| talos-worker-03     | Kubernetes Worker Node        | 12 Cores | 24 GB | 200 GB |

### 🚧 3. Storage 🚧

### 🚧 4. Network 🚧

## 🚧 Software 🚧

### 1. Core Components

- [Longhorn]() - Cluster storage
- [Cert Manager]() - Issue certificates via Let's Encrypt
- [Flux]() - Watch git for repo changes
- [Node Feature Discovery]() - Detect node hardware features
- [SOPS]() - Secret handling

### 2. Services

#### Networking

- [Cilium]() - Cluster networking solution
- [Cloudflare DDNS]() - DNS record updater
- [Blocky]() - DNS level ad-blocking

#### Media

- [Jellyfin]() - Movie & TV Show streaming
- [Seerr]() - Movie & TV Show requester
- [Sonarr]() - TV Show management
- [Radarr]() - Movie management
- [Prowlarr]() - Index management
- [Navidrome]() - Audio streaming
- [Calibre-Web-Automated]() - Book Management
- [Shelfmark]() - Book Requester
- [Recyclarr]() - Profile setter for Sonarr & Radarr

#### Home

- [Home Assistant]() - Home automation dashboard
- [Frigate]() - Security camera NVR
- [Mealie]() - Meal planning
- [NodeRed]() - Automation builder
- [Z-Wave-JS-UI]() - Z-Wave device management

#### Observability

- [Grafana]() - Metrics and logging

#### AI

- [Openwebui]() - AI Frontend

#### Utilities

- [SABnzbd]() - Usenet download client
- [MeTube]() - YouTube downloader
- [IT-Tools]() - Handy developer tools
- [Homepage]() - Home lab dashboard
