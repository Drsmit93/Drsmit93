#!/usr/bin/env bash
# Portfolio adaptation of the Ubuntu NUCbox drive-processing workflow.
# Deliberately read-only: this version never unmounts, formats, discards,
# overwrites, or shuts down a machine. It is not a sanitization utility.
set -Eeuo pipefail

usage() {
    printf 'Usage: bash %s /dev/disk [more-disks]\n' "${0##*/}"
    printf 'Preview only; supply explicit whole-disk paths. No erasure is performed.\n'
}
if (($# == 0)); then
    usage
    exit 0
fi
for cmd in lsblk findmnt readlink grep; do
    command -v "$cmd" >/dev/null || { printf 'Missing tool: %s\n' "$cmd" >&2; exit 1; }
done

declare -A protected=() seen=()
protect_mount() {
    local mount="$1" source ancestry disk type
    # Exact mountpoint lookup. / must resolve to a block disk, or stop.
    if ! source="$(findmnt -n --mountpoint "$mount" -o SOURCE 2>/dev/null)"; then
        [[ "$mount" != / ]] && return 0
        return 1
    fi
    source="${source%%\[*}"
    [[ "$source" == /dev/* ]] || return 1
    ancestry="$(lsblk -spno NAME,TYPE "$source" 2>/dev/null)" || return 1
    local found=0
    while read -r disk type; do
        if [[ "$type" == disk ]]; then
            protected["$(readlink -f -- "$disk")"]=1
            found=1
        fi
    done <<< "$ancestry"
    ((found == 1))
}

for mount in / /boot /boot/efi /cdrom /run/live/medium; do
    protect_mount "$mount" || {
        printf 'Cannot establish protected storage for %s; refusing to classify targets.\n' "$mount" >&2
        exit 2
    }
done

printf '%-24s %-13s %s\n' 'Device' 'Status' 'Preview or reason'
for requested in "$@"; do
    if [[ "$requested" != /dev/* || ! -b "$requested" ]]; then
        printf '%-24s %-13s %s\n' "$requested" 'SKIP' 'Not a block device'
        continue
    fi
    dev="$(readlink -f -- "$requested")"
    [[ -z "${seen[$dev]:-}" ]] || continue
    seen["$dev"]=1

    # Query each property individually so blank transport fields stay blank.
    type="$(lsblk -dn -o TYPE "$dev")"
    tran="$(lsblk -dn -o TRAN "$dev")"
    rm="$(lsblk -dn -o RM "$dev")"
    ro="$(lsblk -dn -o RO "$dev")"
    rota="$(lsblk -dn -o ROTA "$dev")"
    mounts="$(lsblk -nr -o MOUNTPOINTS "$dev")"
    reason=
    if [[ "$type" != disk ]]; then reason='Not a whole disk'
    elif [[ -n "${protected[$dev]:-}" ]]; then reason='Protected boot/OS storage'
    elif [[ "$tran" == usb || "$rm" != 0 || "$ro" != 0 ]]; then reason='USB, removable, or read-only media'
    elif grep -q '[^[:space:]]' <<< "$mounts"; then reason='Mounted filesystem or active swap'
    fi
    if [[ -n "$reason" ]]; then
        printf '%-24s %-13s %s\n' "$dev" 'SKIP' "$reason"
        continue
    fi

    # Classification only; no live erase command is included.
    if [[ "$tran" == nvme ]]; then method='NVMe controller user-data erase (historical method)'
    elif [[ "$tran" == sata || "$tran" == sas || "$tran" == ata ]]; then
        if [[ "$rota" == 0 ]]; then method='SSD discard capability review (historical method)'
        elif [[ "$rota" == 1 ]]; then method='HDD overwrite review (historical method)'
        else method='Unknown rotation state; manual review required'; fi
    else method='Unknown transport; manual review required'
    fi
    printf '%-24s %-13s %s\n' "$dev" 'REVIEW ONLY' "$method"
done
printf '\nPreview complete. No device was changed.\n'
