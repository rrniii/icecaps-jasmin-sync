#!/bin/bash
#SBATCH --job-name="ICECAPS_4"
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

mirror_psd_path "/psd3/arctic/summit/radiosonde" "${archive_base}/radiosonde" 10 "ICECAPS Radiosonde" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/mpl" "${archive_base}/mpl" 10 "ICECAPS MPL" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/capabl" "${archive_base}/capabl" 10 "CAPABL" "${archive_group}"

finish_sync_batch
