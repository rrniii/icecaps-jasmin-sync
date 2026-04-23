#!/bin/bash
#SBATCH --job-name="ICECAPS_RAVEN"
#SBATCH --mem=1G
#SBATCH --account=icecaps
#SBATCH --partition=standard
#SBATCH --qos=standard
#SBATCH --cpus-per-task=1
#SBATCH --output=/home/users/rrniii/bin/icecaps-jasmin-sync/out/%j.out
#SBATCH --error=/home/users/rrniii/bin/icecaps-jasmin-sync/err/%j.err
#SBATCH --time=1-00:00:00

set -u

source "/home/users/rrniii/bin/icecaps-jasmin-sync/icecaps_psd_sync_common.sh"

raven_base="/gws/ssde/j25b/icecaps/RAVENarchive"
raven_group="gws_icecaps"

mirror_psd_path "/psd3/arctic/raven" "${raven_base}" 10 "ICECAPS Raven" "${raven_group}"

finish_sync_batch
