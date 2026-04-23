#!/bin/bash
#SBATCH --partition=short-serial
#SBATCH -o /home/users/rrniii/bin/icecaps-jasmin-sync/out/%j.out 
#SBATCH -e /home/users/rrniii/bin/icecaps-jasmin-sync/err/%j.err
#SBATCH --time=12:00:00
source /home/users/rrniii/.bashrc

conda activate /home/users/rrniii/miniconda3/envs/icecaps_xfer

/home/users/rrniii/bin/rclone sync /gws/nopw/j04/ncas_radar_vol2/data/ICECAPSarchive NGD:GREENLAND/ICECAPSarchive --progress --transfers=12 --checkers=36
