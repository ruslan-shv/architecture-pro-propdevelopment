#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SECURE_DIR="${SCRIPT_DIR}/../secure-manifests"

FAIL=0

for f in "${SECURE_DIR}"/01-secure.yaml "${SECURE_DIR}"/02-secure.yaml "${SECURE_DIR}"/03-secure.yaml; do
  echo "=== $(basename "$f") ==="
  if ! kubectl apply -f "$f" 2>&1; then
    FAIL=1
  fi
  echo ""
done

echo "=== kubectl get pods -n audit-zone ==="
kubectl get pods -n audit-zone 2>&1

exit $FAIL
