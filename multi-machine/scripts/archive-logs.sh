#!/usr/bin/env bash
set -e

mkdir -p logs/archive
date -u +"%Y-%m-%dT%H:%M:%SZ" > logs/archive/lifecycle-timestamp.txt
vagrant status > logs/archive/vagrant-status.txt
echo "Lifecycle information archived."
