# DOKUMEN SERAH TERIMA SESI (SESSION HANDOFF LEDGER)
## Sinkronisasi Ekosistem: Laptop -> HP (Termux) & Hermes Agent

Dokumen ini mencatat status pembaruan terkini seluruh paket bundle distribusi (`ucuk048/persona`) yang dibangun ulang dari konfigurasi aktif laptop.

---

## 1. Metadata Pembaruan & Lingkungan Asal
- **Waktu Build:** `2026-12-29 23:52:50` (WITA / UTC+8)
- **Lingkungan Asal:** Laptop Windows (`~/.gemini/` dan `~/.hermes/`)
- **Perangkat Tujuan:** Laptop (Windows/macOS/Linux), HP Android (Termux), dan Hermes Agent (Nous Research)
- **Status Audit Keamanan & Integritas:** `PASS` (`zipfile.testzip()` bersih, **`leaks=0`** tanpa token PAT/API key maupun path lokal `C:\Users\Administrator`)
- **Repositori Distribusi:** `https://github.com/ucuk048/persona.git` (branch `main`)

| Berkas Bundle | Ukuran | Bytes | Part GitHub (`45 MiB`) | SHA-256 |
| :--- | :--- | :--- | :--- | :--- |
| `antigravity-laptop-bundle.zip` | `99.28 MB` | `104103994` | `3` part (`45` / `45` / `9.28 MB`) | `fd96e07708e0746595e0008081ba5f443814068f4220e2da3dbc1d9b6459ba88` |
| `antigravity-hp-bundle.zip` | `99.27 MB` | `104088036` | `3` part (`45` / `45` / `9.27 MB`) | `d6069d1b9153521645e6b7bbd248d81948667b322b6c1e7bb6cbdee5ce1dc04e` |
| `antigravity-hermes-bundle.zip` | `85.51 MB` | `89663172` | `2` part (`45` / `40.51 MB`) | `09ac23325a8904ba5ba3512475355f1a440e4f56b2aaa1430993ea11d6ea453e` |

Salinan zip utuh tersedia identik di root, `final/`, dan `update/`. Part upload GitHub (`<= 45 MiB` per file) tersedia di `parts/` lengkap dengan `manifest.json`, `SHA256SUMS.txt`, `merge_parts.ps1`, `merge_parts.bat`, dan `merge_parts.sh`.

---

## 2. Ringkasan Komponen Terbundel (Terverifikasi)

- **Total Skills:** **`3.750` skills** (`35.429` file skill, seluruh `SKILL.md` tervalidasi YAML ketat `bom=0 | bad=0` dan terindeks pada `config/skills.json`), termasuk tambahan terbaru `debounce-throttle`, `glosarium-istilah-penelitian` (521 istilah penelitian + 593 rumus & 135 pintasan Excel), `unm-jtik-typst` (+ 6 skill `unm-jtik-*` adaptasi `ITS-Typst/skills` ketat UNM-JTIK), `forensik-naskah`, `anatomy`, `animation-2-5d`, `mineru`, `claude-security`, `copy-any-ui`, `AI-Research-SKILLs`, `orca`, `claude-mem`, `GitNexus`, `remotion-skills`, `slopsans`, `blood-native`, `validatorjs-rs`, `python-humanize-rs`, `sleepytoken`, dan perbaikan `lenis/SKILL.md`.
- **Plugins Aktif:** **`85` direktori plugin terbundel** + `swarm` bawaan (bebas `googlecloudtools.datacloud_telemetry.bak`), dipetakan via `config/plugin_skills_map.json`.
- **Always-On Rules, Settings & Dokumen Inti:**
  - `GEMINI.md` (router modular), `GEMINI_FULL.md`, `AGENTS.md`, `SOUL.md`, `AGY_COMMANDS.md`, `hooks.json`.
  - **7 Always-On Rules** di `config/rules/`: `always-on-skills.md`, `antislop.md`, `auto-persona-skills.md` (diperbarui), `caveman.md`, `pedoman-skripsi-jtik-unm.md` (diperbarui), `ponytail.md`, `rtk-headroom.md`.
  - **Settings & Permissions:** `config/config.json` (registry plugin & `userSettings` tersanitasi), `config/settings.json` (permissions & `autoApprove` tersanitasi), dan `antigravity-cli/settings.json` (`trustedWorkspaces: ["__HOME__"]`, tanpa encoded `statusLine` path lokal).
  - **Updater:** `update_skills.py` (**`132` repositori terdaftar**).
- **Subagents:** **`10` Konoha agent definitions** (`advisor`, `akatsuki`, `anbu`, `chunin`, `genin`, `jonin`, `kage`, `sannin`, `tokubetsu-jonin`, `yamanaka`).
- **Global MCP Servers:**
  - **Laptop (`config/mcp_config.json`, `34` endpoints):** termasuk `craft-anything` v0.7.0, `dart-mcp-server` (`Dart SDK 3.14.1`), `konoha` v2.2.23, `paper-search` v1.30.0, `unprompted` v4.3.3, `mendeley`, `wordcraft`, `genoffice`, `mroffice`, `laporan`, `graphify`, `context-mode`, `playwright`, `agent-device`, `autoclip`, `windows-mcp`, dan lainnya.
  - **HP / Termux (`config/mcp_config.json`, `29` endpoints):** varian POSIX/HTTP tanpa biner khusus Windows.
  - **Hermes (`mcp_config.json` & `mcp_servers.yaml`, `34` endpoints):** format native YAML Hermes (server bertoken dan `.exe` default `enabled: false`).
- **Keamanan & Sanitasi:**
  - Seluruh token PAT (`ghp_...`, `github_pat_...`, `AIza...`, `sk-...`) disterilkan menjadi placeholder (`YOUR_GITHUB_PAT_HERE`, `YOUR_FIGMA_PERSONAL_ACCESS_TOKEN`, dll.) termasuk pada template `README_BACKUP.md`.
  - `globalPermissionGrants`, `remoteControlHostname`, `remoteControlEnabled`, `PATH` mesin lokal, dan seluruh path `C:\Users\Administrator` disterilkan menjadi `__HOME__`.

---

## 3. Cara Menggabungkan Part GitHub & Memasang

### A. Menggabungkan Part (`parts/`)
- **Windows (PowerShell):** `.\parts\merge_parts.ps1` (atau double-click `parts\merge_parts.bat`)
- **Linux / macOS / Termux:** `chmod +x parts/merge_parts.sh && ./parts/merge_parts.sh`

Skrip otomatis menggabungkan seluruh `.part*` kembali ke zip utama di root dan memvalidasi kecocokan **SHA-256**.

### B. Pemasangan di Perangkat Tujuan
- **Laptop Windows:** Ekstrak `antigravity-laptop-bundle.zip` lalu jalankan `.\install.ps1` (atau `install.bat`). Installer kini turut memasang `config/settings.json` beserta backup `.bak`.
- **Laptop Linux / macOS:** Ekstrak lalu jalankan `chmod +x install.sh && ./install.sh`.
- **HP Android (Termux):** Ekstrak `antigravity-hp-bundle.zip` lalu jalankan `chmod +x install.sh && ./install.sh`.
- **Hermes Agent:** Ekstrak `antigravity-hermes-bundle.zip` lalu jalankan `.\install.ps1` (Windows) atau `chmod +x install.sh && ./install.sh` (Linux/macOS).
