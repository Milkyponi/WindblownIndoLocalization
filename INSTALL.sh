#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="${SCRIPT_DIR}/TIMPA_KE_FOLDER_GAME"
BUNDLE_REL="Windblown_Data/StreamingAssets/aa/StandaloneWindows64/0481485bfe25b93ca9ae06f53c853b2f.bundle"
CAT_REL="Windblown_Data/StreamingAssets/aa/catalog.bin"

echo "=============================================================="
echo "  WINDBLOWN - MOD LOKALISASI BAHASA INDONESIA (v1.0.0)"
echo "  Milky Brain Localization  |  Build Steam 27257348"
echo "=============================================================="
echo

if [[ ! -f "${SRC_DIR}/${BUNDLE_REL}" ]]; then
    echo "[ERROR] Folder TIMPA_KE_FOLDER_GAME tidak ditemukan di sebelah INSTALL.sh!"
    echo "Pastikan seluruh isi file .zip sudah diekstrak terlebih dahulu."
    exit 1
fi

GAME_DIR=""
CANDIDATES=(
    "${HOME}/.local/share/Steam/steamapps/common/Windblown"
    "${HOME}/.steam/steam/steamapps/common/Windblown"
    "${HOME}/.var/app/com.valvesoftware.Steam/.local/share/Steam/steamapps/common/Windblown"
    "/run/media/mmcblk0p1/steamapps/common/Windblown"
)

for cand in "${CANDIDATES[@]}"; do
    if [[ -f "${cand}/Windblown.exe" ]]; then
        GAME_DIR="${cand}"
        break
    fi
done

while [[ -z "${GAME_DIR}" || ! -f "${GAME_DIR}/Windblown.exe" ]]; do
    echo "Folder instalasi Windblown tidak ditemukan otomatis."
    read -r -p "Masukkan path folder Windblown (berisi Windblown.exe): " GAME_DIR
    GAME_DIR="${GAME_DIR%\"}"
    GAME_DIR="${GAME_DIR#\"}"
done

echo "Folder game ditemukan: ${GAME_DIR}"
echo
echo "Pilih aksi:"
echo "  [1] Pasang Mod Lokalisasi Bahasa Indonesia (backup otomatis)"
echo "  [2] Uninstall / Kembalikan ke English Original (.orig.bak)"
echo "  [3] Keluar"
echo
read -r -p "Masukkan pilihan (1/2/3): " CHOICE

case "${CHOICE}" in
    1)
        if [[ ! -f "${GAME_DIR}/${BUNDLE_REL}" ]]; then
            echo
            echo "[PERINGATAN] File bundle target (${BUNDLE_REL}) tidak ditemukan!"
            echo "Kemungkinan Windblown baru mendapat update Early Access yang mengubah hash bundle."
            echo "Jangan menimpa paksa — tunggu pembaruan mod di GitHub / KY-Mod Catalog."
            exit 1
        fi
        echo
        echo "[1/2] Membuat backup file original (.orig.bak) jika belum ada..."
        if [[ ! -f "${GAME_DIR}/${BUNDLE_REL}.orig.bak" ]]; then
            cp -p "${GAME_DIR}/${BUNDLE_REL}" "${GAME_DIR}/${BUNDLE_REL}.orig.bak"
            echo "  + Backup bundle dibuat."
        else
            echo "  - Backup bundle sudah ada (dipertahankan)."
        fi
        if [[ ! -f "${GAME_DIR}/${CAT_REL}.orig.bak" ]]; then
            cp -p "${GAME_DIR}/${CAT_REL}" "${GAME_DIR}/${CAT_REL}.orig.bak"
            echo "  + Backup catalog.bin dibuat."
        else
            echo "  - Backup catalog.bin sudah ada (dipertahankan)."
        fi

        echo "[2/2] Menyalin berkas mod lokalisasi..."
        cp -f "${SRC_DIR}/${BUNDLE_REL}" "${GAME_DIR}/${BUNDLE_REL}"
        cp -f "${SRC_DIR}/${CAT_REL}" "${GAME_DIR}/${CAT_REL}"
        chmod 644 "${GAME_DIR}/${BUNDLE_REL}" "${GAME_DIR}/${CAT_REL}"

        echo
        echo "[SUKSES] Mod Lokalisasi Bahasa Indonesia Windblown v1.0.0 berhasil dipasang!"
        echo "Pastikan bahasa game diatur ke English (default) lalu mainkan."
        ;;
    2)
        if [[ ! -f "${GAME_DIR}/${BUNDLE_REL}.orig.bak" || ! -f "${GAME_DIR}/${CAT_REL}.orig.bak" ]]; then
            echo "[ERROR] File backup .orig.bak tidak ditemukan."
            echo "Gunakan Steam > Verify integrity of game files untuk mengembalikan ke vanilla."
            exit 1
        fi
        cp -f "${GAME_DIR}/${BUNDLE_REL}.orig.bak" "${GAME_DIR}/${BUNDLE_REL}"
        cp -f "${GAME_DIR}/${CAT_REL}.orig.bak" "${GAME_DIR}/${CAT_REL}"
        chmod 644 "${GAME_DIR}/${BUNDLE_REL}" "${GAME_DIR}/${CAT_REL}"
        echo "[SUKSES] Windblown berhasil dikembalikan ke versi English original!"
        ;;
    *)
        exit 0
        ;;
esac
