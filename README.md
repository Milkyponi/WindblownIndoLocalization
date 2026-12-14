![Windblown Indonesian Localization](banner.png)

# Windblown — Mod Lokalisasi Bahasa Indonesia

[![Version](https://img.shields.io/badge/Version-v1.0.0-9333ea?style=for-the-badge)](https://github.com/Milkyponi/WindblownIndoLocalization/releases)
[![Coverage](https://img.shields.io/badge/Dialog%20%26%20Lore-100%25-22c55e?style=for-the-badge)](#cakupan-lokalisasi)
[![UI Policy](https://img.shields.io/badge/UI%20%26%20Penamaan-English%20Original-3b82f6?style=for-the-badge)](#kebijakan-bahasa)
[![Platform](https://img.shields.io/badge/Platform-Windows%20%7C%20Linux%20%7C%20Steam%20Deck-6b21a8?style=for-the-badge)](#cara-pemasangan)
[![Donate](https://img.shields.io/badge/Trakteer-Dukung%20Proyek%20Ini-be1e2d?style=for-the-badge&logo=ko-fi&logoColor=white)](https://trakteer.id/milkyponi)

Mod lokalisasi Bahasa Indonesia untuk **Windblown** (Motion Twin — Unity 6 `6000.3.20f1` IL2CPP / Steam BuildID `27257348`). Bekerja secara native lewat injeksi langsung ke satu berkas Addressables StringTable (`~334 KB`) + penyesuaian 8 byte CRC32/ukuran pada `catalog.bin` **tanpa membutuhkan BepInEx, MelonLoader, atau DLL loader pihak ketiga** — ringan, langsung aktif otomatis pada bahasa **English** bawaan (*zero-config*), dan kompatibel di Windows, Linux/Proton, serta Steam Deck.

---

## Kebijakan Bahasa

- **Dialog & Lore Berkarakter (*Voice Register Sheet*)**:
  - Setiap tokoh di Ark dan Vortex diterjemahkan kontekstual non-literal sesuai persona masing-masing: **Yua** yang tenang dan dewasa, **Mama** yang puitis dan menghantui, **Eperin** yang tegas namun hangat, **Sigourney** yang panikan, **Cuprik** yang blak-blakan, **FREND-43V3R** & **BF-43V3R** bergaya mekanis-glitched, **Carlos** yang grumpy di Onsen vs **Carlos Spirit** yang idealis, hingga **Velvette** lengkap dengan sinkronisasi fonetik kata terbata-bata (*Stutter Synchronization*).
  - Pesan rahasia kapitalisasi di dialog lore biome (mis. `DIE` → `MATI`) serta seluruh animasi teks (`[sh]`, `[sl]`, `[w]`, `[wh]`, `[s]`, `[f]`, `[pause]`), tag Rich Text TMP, dan variabel dinamis SmartFormat dipelihara 100% utuh.
- **English UI & Penamaan Original**:
  - Seluruh menu utama, *Options*, label HUD/tombol aksi, nama senjata, Trinket, Gift/Boon, Upgrade, status efek (*Criticals*, *Curse*, *Freeze*, *Parry*, *Alterattack*, *Crystallize*), Biome, dan tingkat kesulitan tetap dalam **Bahasa Inggris original** agar selaras dengan wiki dan panduan build komunitas internasional.

---

## Cakupan Lokalisasi

Total naskah dalam game: **7.134 entri non-kosong** (52.651 kata) pada **19 tabel `StringTable`**.
Sebanyak **5.423 entri** lintas 13 tabel masuk cakupan lokalisasi (**5.182 string berubah** di kontainer aktif + 241 entri non-verbal/nama tokoh/SFX/stat murni yang wajar identik), dan **1.711 entri** (`666` `_NAME`/HUD hybrid + `1.045` pada 6 tabel UI murni) dipertahankan English original.

| Tabel | Target Terjemahan | String Berubah | Keep-EN | Cakupan |
|---|---:|---:|---:|---|
| `BoscoDialogs` | 4.300 | 4.075 | 0 | 100% dialog utama, tutorial, NPC Ark, quest, biome, Sanctuary, Tempest & Ending |
| `BoscoBoons` | 382 | 367 | 206 | Deskripsi Gift, Boost, Affix & Pulsor; nama item tetap EN |
| `BoscoObjectives` | 131 | 131 | 0 | Seluruh objektif misi & opsi pilihan dialog NPC |
| `BoscoLoreDialogs` | 98 | 97 | 0 | Surat Codex Sigourney, Laporan Situasi Pietro & bisikan lore biome |
| `BoscoHUBLoreObject` | 85 | 85 | 0 | Seluruh prosa *Memori* skin, senjata & trinket di Ark |
| `BoscoGame` | 81 | 81 | 165 | Deskripsi item quest, tantangan, Endless mode, peringatan & monolog; tombol HUD tetap EN |
| `BoscoPermanentUpgrades` | 76 | 76 | 96 | Deskripsi & syarat upgrade permanen Ark; nama upgrade tetap EN |
| `BoscoAchievements` | 71 | 71 | 71 | Deskripsi syarat Achievement; nama Achievement tetap EN |
| `BoscoTutorials` | 57 | 57 | 9 | Penjelasan mekanik tutorial & 38 tips loading screen; label tombol aksi tetap EN |
| `BoscoTooltips` | 41 | 41 | 47 | Penjelasan mekanik status & tag `<advanced>`; judul status & rarity tetap EN |
| `BoscoTrinkets` | 38 | 38 | 39 | Deskripsi efek Trinket; nama Trinket tetap EN |
| `BoscoWeapons` | 33 | 33 | 33 | Deskripsi & mekanik `[Held]` senjata; nama senjata tetap EN |
| `BoscoNotifications` | 30 | 30 | 0 | Notifikasi co-op, tantangan & timer dinamis |
| `BoscoMenus` / `MultiplayerMenus` / `Dictionary` / `Credits` / `Inputs` / `Names` | 0 | 0 | 1.045 | 100% Keep-EN Original |
| **TOTAL (19 Tabel)** | **5.423** | **5.182** | **1.711** | **100% Dialog, Lore & Deskripsi / English UI Original** |

---

## Cara Pemasangan

### Opsi 1 — Otomatis via [KY-Mod Catalog](https://github.com/Milkyponi/KY-Mod-Catalog) (Disarankan)
Buka aplikasi **[KY-Mod Catalog](https://github.com/Milkyponi/KY-Mod-Catalog)** (belum punya? unduh versi Windows/Linux di halaman [Releases KY-Mod Catalog](https://github.com/Milkyponi/KY-Mod-Catalog/releases)), cari **Windblown**, lalu klik **Install**. Aplikasi otomatis memeriksa kecocokan hash versi game, mencadangkan berkas vanilla, dan mendukung rollback 1-klik.

### Opsi 2 — Skrip 1-Klik (Windows / Linux / Steam Deck)
1. Unduh arsip `.zip` rilis terbaru dari halaman **[Releases](https://github.com/Milkyponi/WindblownIndoLocalization/releases)**.
2. Ekstrak seluruh isi arsip `.zip` ke folder sementara.
3. Jalankan installer sesuai OS:
   - **Windows**: Klik ganda `INSTALL.bat`, lalu pilih **`[1]`**.
   - **Linux / Steam Deck**: Buka terminal di folder hasil ekstrak dan jalankan `bash INSTALL.sh`, lalu pilih **`[1]`**.
4. Jalankan game dengan pengaturan bahasa **English** (default).

### Opsi 3 — Pemasangan Manual (Drop-In)
1. Buka folder instalasi **Windblown** (di Steam: klik kanan *Windblown* → *Manage* → *Browse local files*).
2. Cadangkan (*backup*) terlebih dahulu dua berkas asli ini:
   - `Windblown_Data/StreamingAssets/aa/catalog.bin`
   - `Windblown_Data/StreamingAssets/aa/StandaloneWindows64/0481485bfe25b93ca9ae06f53c853b2f.bundle`
3. Salin folder `Windblown_Data` dari dalam `TIMPA_KE_FOLDER_GAME/` ke folder root instalasi game, lalu timpa (*Replace*).

### Cara Uninstall / Rollback
- **Via skrip**: Jalankan `INSTALL.bat` / `INSTALL.sh` lalu pilih **`[2]`**.
- **Via Steam**: Klik kanan *Windblown* → *Properties* → *Installed Files* → *Verify integrity of game files*.

> **Catatan Early Access:** Pembaruan resmi dari Motion Twin dapat mengubah `catalog.bin` dan hash bundle lokalisasi. Jika game baru saja diperbarui dan installer/KY-Mod Catalog melaporkan ketidakcocokan versi, jangan timpa paksa — tunggu pembaruan mod terbaru pada tab *Releases*.

---

## ☕ Dukung Proyek Ini (Donate)

Jika mod lokalisasi ini membantumu menikmati cerita, lore, dan mekanik **Windblown** dengan lebih seru, kamu bisa mendukung keberlanjutan proyek lokalisasi game indie & AAA Bahasa Indonesia lainnya lewat Trakteer:

[![Dukung di Trakteer](https://img.shields.io/badge/Trakteer-milkyponi-be1e2d?style=for-the-badge&logo=ko-fi&logoColor=white)](https://trakteer.id/milkyponi)

👉 **https://trakteer.id/milkyponi**
