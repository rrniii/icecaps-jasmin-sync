#!/bin/bash
#SBATCH --job-name="ICECAPSACE_NOAA_JASMIN_xfer_0"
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

mirror_psd_path "/psd3/arctic/summit/ace" "${archive_base}/ace" 10 "ICECAPS ACE" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/cpc" "${archive_base}/cpc" 10 "ICECAPS CPC" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/fluxtower" "${archive_base}/fluxtower" 10 "ICECAPS Fluxtower" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/opc" "${archive_base}/opc" 10 "ICECAPS OPC" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/aeri" "${archive_base}/aeri" 12 "ICECAPS AERI" "${archive_group}"

finish_sync_batch
