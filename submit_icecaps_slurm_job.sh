#!/bin/bash

set -euo pipefail

if [[ $# -ne 1 ]]; then
    printf 'Usage: %s /abs/path/to/job.sh\n' "$0" >&2
    exit 2
fi

job_script="$1"

if [[ ! -f "${job_script}" ]]; then
    printf 'Job script not found: %s\n' "${job_script}" >&2
    exit 1
fi

job_name="$(
    awk -F= '
        /^#SBATCH --job-name=/ {
            gsub(/"/, "", $2)
            print $2
            exit
        }
    ' "${job_script}"
)"

if [[ -z "${job_name}" ]]; then
    printf 'Could not determine Slurm job name from %s\n' "${job_script}" >&2
    exit 1
fi

if squeue --me -h -o '%j' | grep -Fxq "${job_name}"; then
    printf 'Skipping submit for %s: job already queued or running.\n' "${job_name}"
    exit 0
fi

sbatch "${job_script}"
