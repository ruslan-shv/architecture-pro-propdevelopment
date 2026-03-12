#!/bin/bash

INPUT="${1:-audit.log}"
OUTPUT="${2:-audit-extract.json}"

jq -s '[.[] | select(
  (.objectRef.resource? == "secrets" and (.verb? == "get" or .verb? == "list")) or
  (.objectRef.subresource? == "exec") or
  (.objectRef.resource? == "pods" and .verb? == "create" and (.requestObject.spec.containers[]? | .securityContext.privileged? == true)) or
  (.objectRef.resource? == "rolebindings" and (.verb? == "create" or .verb? == "update" or .verb? == "patch")) or
  ((.requestURI? | ascii_downcase?) | contains("audit-policy"))
)]' "$INPUT" > "$OUTPUT"
