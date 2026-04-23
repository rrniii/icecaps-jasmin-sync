# ICECAPS JASMIN Sync

Slurm batch scripts and cron wiring for mirroring ICECAPS and RAVEN datasets from the NOAA PSD FTP service onto JASMIN storage.

## Layout

- `ICECAPSACE_NOAA_JASMIN_xfer_0.sh` to `ICECAPSACE_NOAA_JASMIN_xfer_5.sh`: PSD dataset sync batches
- `ICECAPSACE_NOAA_JASMIN_xfer_RAVEN.sh`: RAVEN sync batch
- `ICECAPSACE_JASMIN_NGD_xfer.sh`: NGD transfer script
- `icecaps_psd_sync_common.sh`: shared `lftp` helper functions
- `submit_icecaps_slurm_job.sh`: cron-safe Slurm submit wrapper

## Scheduling

User cron launches the PSD/RAVEN jobs daily via `crontamer` and `submit_icecaps_slurm_job.sh`.

## Notes

- The canonical path is `/home/users/rrniii/bin/icecaps-jasmin-sync`.
- A compatibility symlink remains at `/home/users/rrniii/bin/master-capabl-bashscripts` for existing running jobs and legacy references.
