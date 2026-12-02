#!/usr/bin/env bash
set -euo pipefail

alucard_revision=2ec2ce17caeaf1f9cd5e2fb064235fd48dd313bb
exec uv tool run --isolated --no-config --python '>=3.11' \
    --from "generador-examenes @ git+https://github.com/INGCOM-UNRN/alucarD@${alucard_revision}" \
    alucard "$@"
