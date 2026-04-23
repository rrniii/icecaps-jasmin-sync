#!/bin/bash
#SBATCH --job-name="ICECAPS_1"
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

mirror_psd_path "/psd3/arctic/summit/masc" "${archive_base}/masc" 10 "ICECAPS Masc" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/bambooforest" "${archive_base}/bambooforest" 10 "ICECAPS Bambooforest" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/mwr_snow_class" "${archive_base}/mwr_snow_class" 10 "ICECAPS MWR Snow Class" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/ozonesonde" "${archive_base}/ozonesonde" 10 "ICECAPS Ozonesonde" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/clasp" "${archive_base}/clasp" 10 "ICECAPS Clasp" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/sonic" "${archive_base}/sonic" 10 "ICECAPS Sonic" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/temp" "${archive_base}/temp" 10 "ICECAPS Temp" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/cloudprobe" "${archive_base}/cloudprobe" 10 "ICECAPS Cloudprobe" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/cesm" "${archive_base}/cesm" 10 "ICECAPS CESM" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/BBrad_noaa" "${archive_base}/BBrad_noaa" 10 "ICECAPS BBrad NOAA" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/marshall_experiment" "${archive_base}/marshall_experiment" 10 "ICECAPS Marshall Experiment" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/MEaSUREs" "${archive_base}/MEaSUREs" 10 "ICECAPS MEaSUREs" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/mergesonde" "${archive_base}/mergesonde" 10 "ICECAPS Mergesonde" "${archive_group}"

finish_sync_batch
