#!/bin/bash
#SBATCH --job-name="ICECAPS_5"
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

archive_base="/gws/ssde/j25b/icecaps/ICECAPSarchive"
archive_group="gws_ncas_radar"

mirror_psd_path "/psd3/arctic/summit/mwr" "${archive_base}/mwr" 10 "ICECAPS MWR" "${archive_group}"
# mirror_psd_path "/psd3/arctic/summit/mmcr" "${archive_base}/mmcr" 10 "ICECAPS MMCR" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/icecam" "${archive_base}/icecam" 10 "ICECAPS Icecam" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/logs" "${archive_base}/logs" 10 "ICECAPS Logs" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/poss" "${archive_base}/poss" 10 "ICECAPS POSS" "${archive_group}"

finish_sync_batch
