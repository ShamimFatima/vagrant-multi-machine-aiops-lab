# Vagrant Multi-Machine AIOps Lab

A hands-on DevOps and AIOps project using Vagrant, Docker, Ansible,
Nginx, Python and YAML on Ubuntu 24.04.

## Lab Tasks

1. Custom Docker image creation
2. Vagrant single-machine lifecycle
3. YAML-based multi-machine provisioning
4. Shell provisioners
5. Ansible configuration management
6. Vagrant triggers and lifecycle automation
7. Troubleshooting five infrastructure faults
8. AIOps anomaly detection and automated remediation

## Technology Stack

- Ubuntu 24.04
- Docker 29
- Vagrant 2.4.9
- Ansible Core 2.17.7
- Python 3.12
- Nginx
- YAML

## AIOps Results

| Node | Error rate before | Error rate after |
|------|-------------------|------------------|
| web1 | 2% | 2% |
| web2 | 26% | 0% |

Anomaly detection identified web2 and automated remediation
successfully restored its simulated traffic to a healthy state.

## Setup

Install Docker, Vagrant and Python.

Create a Vagrant SSH key and copy its public key into the base directory:

    mkdir -p keys
    ssh-keygen -t ed25519 -f keys/vagrant_lab_key -N ""
    cp keys/vagrant_lab_key.pub base/vagrant_lab_key.pub

Build the base image:

    docker build -t aiops/vagrant-base:24.04 base/

Start the multi-machine environment:

    cd multi-machine
    source ../env.sh
    vagrant up

## Security

Private SSH keys, virtual environments, Vagrant state and generated logs
are excluded from version control.
