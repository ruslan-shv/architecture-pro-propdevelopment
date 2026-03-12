#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSECURE_DIR="${SCRIPT_DIR}/../insecure-manifests"

FAIL=0

for f in "${INSECURE_DIR}"/01-privileged-pod.yaml "${INSECURE_DIR}"/02-hostpath-pod.yaml "${INSECURE_DIR}"/03-root-user-pod.yaml; do
  echo "=== $(basename "$f") ==="
  if kubectl apply -f "$f" 2>&1; then
    FAIL=1
  fi
  echo ""
done

exit $FAIL
