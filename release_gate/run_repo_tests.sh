#!/usr/bin/env bash
set -euo pipefail
log() { printf '[policyguard-ci] %s\n' "$*"; }
log "Vul4J: JDK 8, targeted xss bundle test XSSAPIImplTest"
mvn -B -ntp -pl bundles/extensions/xss -am test -Dtest=XSSAPIImplTest -DfailIfNoTests=false
if command -v syft >/dev/null 2>&1; then
  log "generating SBOM"
  syft dir:. -o cyclonedx-json=sbom.cdx.json
else
  log "syft not installed; SBOM step skipped"
fi
log "done"
