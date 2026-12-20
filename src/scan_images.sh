#!/bin/bash

PODMAN_SOCK=$(podman machine inspect --format '{{.ConnectionInfo.PodmanSocket.Path}}')

for img in $(podman images --format '{{.Repository}}:{{.Tag}}' | grep '^localhost/'); do
  echo "=== Scanning $img ==="
  trivy image --image-src podman --podman-host "$PODMAN_SOCK" "$img"
done