#!/bin/bash
#SBATCH --job-name="ICECAPS_3"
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

mirror_psd_path "/psd3/arctic/summit/ozone" "${archive_base}/ozone" 2 "ICECAPS Ozone" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/ozonesonde" "${archive_base}/ozonesonde" 2 "ICECAPS Ozonesonde" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/qc" "${archive_base}/qc" 2 "ICECAPS QC" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/seb" "${archive_base}/seb" 2 "ICECAPS SEB" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/SFCMET" "${archive_base}/SFCMET" 2 "ICECAPS SFCMET" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/shupeturner" "${archive_base}/shupeturner" 2 "ICECAPS Shupeturner" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/sodar" "${archive_base}/sodar" 2 "ICECAPS Sodar" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/sonic" "${archive_base}/sonic" 2 "ICECAPS Sonic" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/ssmi" "${archive_base}/ssmi" 2 "ICECAPS SSMI" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/temperature" "${archive_base}/temperature" 2 "ICECAPS Temperature" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/tsi" "${archive_base}/tsi" 2 "ICECAPS TSI" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/vaisala" "${archive_base}/vaisala" 2 "ICECAPS Vaisala" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/weeklyphotos" "${archive_base}/weeklyphotos" 2 "ICECAPS Weekly Photos" "${archive_group}"

finish_sync_batch
