#!/bin/bash
#SBATCH --job-name="ICECAPS_2"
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

mirror_psd_path "/psd3/arctic/summit/aethalometer" "${archive_base}/aethalometer" 10 "ICECAPS Aethalometer" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/AWS" "${archive_base}/AWS" 10 "ICECAPS AWS" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/BBradiation" "${archive_base}/BBradiation" 10 "ICECAPS BBradiation" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/BBrad_noaa" "${archive_base}/BBrad_noaa" 10 "ICECAPS BBrad NOAA" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/ceilometer" "${archive_base}/ceilometer" 10 "ICECAPS Ceilometer" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/cesm" "${archive_base}/cesm" 10 "ICECAPS CESM" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/cloudprobe" "${archive_base}/cloudprobe" 10 "ICECAPS Cloudprobe" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/dopplidar" "${archive_base}/dopplidar" 10 "ICECAPS Dopplidar" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/ecmwf" "${archive_base}/ecmwf" 10 "ICECAPS ECMWF" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/erai" "${archive_base}/erai" 10 "ICECAPS ERAI" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/gfs" "${archive_base}/gfs" 10 "ICECAPS GFS" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/hotplate" "${archive_base}/hotplate" 10 "ICECAPS Hotplate" "${archive_group}"
mirror_psd_path "/psd3/arctic/summit/icepic" "${archive_base}/icepic" 10 "ICECAPS Icepic" "${archive_group}"

finish_sync_batch
