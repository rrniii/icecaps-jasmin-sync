#!/bin/bash

readonly PSD_FTP_HOST="ftp1.esrl.noaa.gov"
readonly PSD_FTP_USER="anonymous"
readonly PSD_FTP_PASSWORD="rrniii.alerts@gmail.com"
readonly ALERT_EMAIL="rrniii.alerts@gmail.com"
readonly LFTP_BIN="/gws/smf/j04/ncas_radar/software/miniconda3_radar_group_20200519/envs/icecaps_xfer/bin/lftp"

sync_failures=0

if [[ ! -x "${LFTP_BIN}" ]]; then
    printf 'Missing lftp binary: %s\n' "${LFTP_BIN}" >&2
    exit 1
fi

send_status_mail() {
    local subject="$1"
    local body="$2"

    if command -v mail >/dev/null 2>&1; then
        mail -s "${subject}" "${ALERT_EMAIL}" <<< "${body}"
    else
        printf 'mail command not found, skipping notification: %s\n' "${subject}" >&2
    fi
}

prepare_target_dir() {
    local local_path="$1"
    local target_group="${2:-}"

    mkdir -p "${local_path}"

    if [[ -n "${target_group}" ]]; then
        chgrp "${target_group}" "${local_path}"
    fi

    chmod 2775 "${local_path}"
}

mirror_psd_path() {
    local remote_path="$1"
    local local_path="$2"
    local parallel="$3"
    local label="$4"
    local target_group="${5:-}"

    prepare_target_dir "${local_path}" "${target_group}"

    if "${LFTP_BIN}" -u "${PSD_FTP_USER},${PSD_FTP_PASSWORD}" -e "mirror --continue --only-newer --verbose --parallel=${parallel} ${remote_path} ${local_path}; quit" "${PSD_FTP_HOST}"; then
        send_status_mail "${label} Transferred" "Done"
    else
        sync_failures=$((sync_failures + 1))
        send_status_mail "${label} Failed" "Transfer failed: ${remote_path} -> ${local_path}"
    fi
}

finish_sync_batch() {
    if (( sync_failures > 0 )); then
        printf '%s transfer(s) failed.\n' "${sync_failures}" >&2
        return 1
    fi
}
