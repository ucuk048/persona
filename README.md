# Antigravity Persona & Ecosystem Bundles

Repositori resmi distribusi bundle persona, pengaturan Antigravity (AGY), **`3.750` AI Agent Skills**, **`85` Plugin Aktif** (+ `swarm` bawaan), **`7` Always-On Rules**, **`10` Subagen Konoha**, **`config/settings.json` + `antigravity-cli/settings.json`**, **`update_skills.py` (`132` repositori)**, serta **`34` Global MCP Server Endpoints** (`29` POSIX/HTTP untuk HP/Termux) untuk ekosistem **Antigravity CLI/IDE (AGY)** dan **Hermes Agent (Nous Research)**.

Seluruh paket telah disanitasi (`leaks=0`, tanpa token PAT/API key maupun path profil mesin) dan dipecah menjadi part **`<= 45 MiB`** di folder `parts/` agar aman diunggah ke GitHub tanpa peringatan batas `50 MiB` maupun `100 MiB`.

---

## Ringkasan Build Terbaru (`2026-12-29 23:52:50`)

- **`3.750` Agent Skills Terverifikasi (`bom=0 | bad=0`):** Termasuk `debounce-throttle`, `glosarium-istilah-penelitian` (521 istilah penelitian + 593 rumus & 135 pintasan Excel), `unm-jtik-typst` (+ 6 skill `unm-jtik-*` adaptasi `ITS-Typst/skills` ketat UNM-JTIK), `forensik-naskah`, `anatomy`, `animation-2-5d`, `mineru`, `claude-security`, `copy-any-ui`, `AI-Research-SKILLs`, `orca`, `claude-mem`, `GitNexus`, `remotion-skills`, `slopsans`, `blood-native`, `validatorjs-rs`, `python-humanize-rs`, `sleepytoken`, dan perbaikan `lenis/SKILL.md`.
- **`85` Plugin Terbundel (+ `swarm` bawaan):** Termasuk plugin Marketplace terbaru (`cloudflare`, `supabase`, `github`, `canva`, `stitch`, `flutter`, `gemini-api`, `google-developer-knowledge`, `google-antigravity-sdk`, `data-agent-kit-plugin`, `chemistry`, `earth-science`, `genomics`, `mass-spectrometry`, `science-overview`, `scientific-literature`, `structural-biology`) tanpa folder telemetry `.bak`.
- **`7` Always-On Rules & Dokumen Inti:** `GEMINI.md`, `GEMINI_FULL.md`, `AGENTS.md`, `SOUL.md`, `AGY_COMMANDS.md`, `hooks.json`, serta seluruh rule terbaru (`always-on-skills.md`, `antislop.md`, `auto-persona-skills.md`, `caveman.md`, `pedoman-skripsi-jtik-unm.md`, `ponytail.md`, `rtk-headroom.md`).
- **Settings & Permissions Lengkap:** `config/config.json`, `config/settings.json` (permissions + `autoApprove`), dan `antigravity-cli/settings.json` (seluruhnya tersanitasi `__HOME__`).
- **`34` MCP Laptop/Hermes & `29` MCP HP/Termux:** Termasuk `craft-anything` v0.7.0, `dart-mcp-server` (`Dart SDK 3.14.1`), `konoha` v2.2.23, `paper-search` v1.30.0, `unprompted` v4.3.3, `mendeley`, `wordcraft`, `genoffice`, `mroffice`, `laporan`, `graphify`, `context-mode`, `playwright`, `agent-device`, `autoclip`, `windows-mcp`, dan lainnya.
- **Sterilisasi Keamanan:** Seluruh token (`ghp_...`, `github_pat_...`, `AIza...`, `sk-...`) disterilkan menjadi placeholder, termasuk template `README_BACKUP.md`, dan path `C:\Users\Administrator` diganti `__HOME__`.

---

## Daftar Bundle & Part GitHub (`parts/`)

| Berkas Bundle | Ukuran Utuh | Part di `parts/` (`<= 45 MiB`) | SHA-256 |
| :--- | :--- | :--- | :--- |
| `antigravity-laptop-bundle.zip` | `99.28 MB` | `3` part (`.part01` `45 MB`, `.part02` `45 MB`, `.part03` `9.28 MB`) | `fd96e07708e0746595e0008081ba5f443814068f4220e2da3dbc1d9b6459ba88` |
| `antigravity-hp-bundle.zip` | `99.27 MB` | `3` part (`.part01` `45 MB`, `.part02` `45 MB`, `.part03` `9.27 MB`) | `d6069d1b9153521645e6b7bbd248d81948667b322b6c1e7bb6cbdee5ce1dc04e` |
| `antigravity-hermes-bundle.zip` | `85.51 MB` | `2` part (`.part01` `45 MB`, `.part02` `40.51 MB`) | `09ac23325a8904ba5ba3512475355f1a440e4f56b2aaa1430993ea11d6ea453e` |

Salinan zip utuh tersedia identik di root, `final/`, dan `update/`. Berkas part untuk upload GitHub tersedia di `parts/` lengkap dengan `manifest.json`, `SHA256SUMS.txt`, `merge_parts.ps1`, `merge_parts.bat`, dan `merge_parts.sh`.

---

## Panduan Menggabungkan Part & Instalasi

### 1. Gabungkan Part (bila mengunduh dari `parts/`)
- **Windows:** `.\parts\merge_parts.ps1` (atau `parts\merge_parts.bat`)
- **Linux / macOS / Termux:** `chmod +x parts/merge_parts.sh && ./parts/merge_parts.sh`

### 2. Pasang Bundle
- **Laptop (Windows):** Ekstrak `antigravity-laptop-bundle.zip`, lalu jalankan `.\install.ps1` (atau `install.bat`). Installer menyalin skills, plugins + `plugin_skills_map.json`, rules, agents, hooks, `config.json`, `config/settings.json`, `antigravity-cli/settings.json`, dan menggabungkan `mcp_config.json`.
- **Laptop (Linux / macOS):** Ekstrak, lalu jalankan `chmod +x install.sh && ./install.sh`.
- **HP Android (Termux):** Ekstrak `antigravity-hp-bundle.zip`, lalu jalankan `chmod +x install.sh && ./install.sh`.
- **Hermes Agent:** Ekstrak `antigravity-hermes-bundle.zip`, lalu jalankan `.\install.ps1` (Windows) atau `chmod +x install.sh && ./install.sh` (Linux/macOS).

Isi token PAT pribadi pada `~/.gemini/config/mcp_config.json` (dan `~/.gemini/antigravity/mcp_config.json`) bila memakai `github-mcp-server` atau `figma`.

Dikelola oleh **[@ucuk048](https://github.com/ucuk048)**.
