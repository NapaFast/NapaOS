<h1 align="center">
  <img loading="lazy" src="readme-res/banner.svg" alt="NapaOS Banner"/>
</h1>
<p align="center">
  <a href="https://github.com/NapaFast/NapaOS/blob/main/LICENSE"><img loading="lazy" src="https://img.shields.io/github/license/NapaFast/NapaOS?style=for-the-badge&logo=github"/></a>
  <a href="https://github.com/NapaFast/NapaOS/commits/main"><img loading="lazy" src="https://img.shields.io/github/last-commit/NapaFast/NapaOS/main?style=for-the-badge"/></a>
  <a href="https://github.com/NapaFast/NapaOS/stargazers"><img loading="lazy" src="https://img.shields.io/github/stars/NapaFast/NapaOS?style=for-the-badge"/></a>
  <img loading="lazy" src="https://img.shields.io/badge/One%20UI-9.0-1466FF?style=for-the-badge&logo=samsung&logoColor=white"/>
  <img loading="lazy" src="https://img.shields.io/badge/Android-17-00C8FF?style=for-the-badge&logo=android&logoColor=white"/>
</p>
<p align="center"><b>NapaOS</b> is a refined, stable One UI 9.0 (Android 17) custom ROM for Samsung Galaxy A52 4G (<code>a52q</code>), developed by <b>NapaFast</b>.</p>

# What is NapaOS?
**NapaOS** is a custom firmware built to bring the latest **Samsung One UI 9.0 (Android 17)** experience—ported from flagship **Galaxy S23 (`SM-S911B` / `S911BXXSAGZL3`)** firmware—to the **Samsung Galaxy A52 4G (`SM-A525F` / `SM-A525M`)**.

Built on top of the open-source **UN1CA** ROM build system, NapaOS focuses on daily-driver stability, smooth performance, modern UI polish, full Galaxy AI integration, and rock-solid clean & dirty flashing.

Bug reports, suggestions, and pull requests are always welcome via [GitHub Issues](https://github.com/NapaFast/NapaOS/issues).

# Supported Devices
- **Samsung Galaxy A52 4G (`a52q`)** — `SM-A525F` & `SM-A525M` (Global SIM / 7,210+ carrier APNs supported)

# Features
### Core Features:
- Based on **Galaxy S23 One UI 9.0 / Android 17** (`S911BXXSAGZL3`) firmware
- **EROFS** read-only filesystem for fast boot and storage efficiency
- Powered by **Valeryn-KSU** kernel (KernelSU ready)
- **Full Galaxy AI Suite:**
  - Now Brief
  - Audio Eraser
  - Photo Assist & Object / Shadow / Reflection Eraser
  - Drawing Assist
  - Browsing Assist & Transcript Assist
  - Note Assist & Writing Assist
  - Call Assist & Interpreter
  - Semantic Search & Image Clipper
- High-end One UI animations & Native/Live blur support
- Permanent **CE Storage Unlock Fix** (`LockSettingsService`) for `first_api_level <= 30` — clean & dirty flash safely with PIN/Pattern/Password lock enabled (no `"Phone is starting..."` hang)
- Adaptive refresh rate, Extra brightness, Adaptive color tone & Outdoor mode
- Picture remaster, Multi-user support, Dual Messenger for all apps & Custom FlipFont support
- Debloated from unnecessary background services & Qualcomm debug/sample apps (`QAIOR`)
- [BluetoothLibraryPatcher](https://github.com/3arthur6/BluetoothLibraryPatcher) & [KnoxPatch](https://github.com/salvogiangri/KnoxPatch) integrated
- Extra CSC features enabled (Call recording, Hiya, Network speed in status bar, AltZLife)

### NapaOS-Exclusive Features:
- **Redesigned NapaOS Settings** with clean categorized menus and working Reboot-to-Recovery controls
- **Redesigned NapaOS Updates** integrated directly in Main Settings (under *About phone*)
- Native/Live blur toggle & One UI Home animations options
- Vulkan renderer toggle & Games FPS unlock toggle
- Key attestation spoof ([TrickyStore](https://github.com/5ec1cff/TrickyStore)) & Play Integrity Fix integrated
- Hide installed apps ([Hide My Applist](https://github.com/Dr-TSNG/Hide-My-Applist)) & Hide developer options
- App downgrade toggle, old `targetSdk` install toggle & secure screenshot toggle
- Unlimited backup storage on Google Photos

# Installation
### Clean Flash (Recommended for first-time installation)
1. Boot into **TWRP Recovery**.
2. Flash the `NapaOS_v1.0_Stable_Final_*_a52q-sign.zip` package.
3. Go to **Wipe → Format Data**, type `yes`, and confirm.
4. Tap **Reboot → System**.

### Dirty Flash (Upgrading from previous NapaOS / UN1CA builds)
1. Boot into **TWRP Recovery**.
2. Flash the latest `NapaOS` ZIP directly (no Format Data required).
3. Tap **Reboot → System**.

# Licensing
This project is licensed under the terms of the [GNU General Public License v3.0](LICENSE). External dependencies may be distributed under their respective open-source licenses:
- [android-tools](https://github.com/nmeum/android-tools) ([Apache-2.0](https://github.com/nmeum/android-tools/blob/master/LICENSE))
- [apktool](https://github.com/iBotPeaches/Apktool) ([Apache-2.0](https://github.com/iBotPeaches/Apktool/blob/master/LICENSE.md))
- [erofs-utils](https://github.com/sekaiacg/erofs-utils/) ([GPL-2.0](https://github.com/sekaiacg/erofs-utils/blob/dev/LICENSES/GPL-2.0) / [Apache-2.0](https://github.com/sekaiacg/erofs-utils/blob/dev/LICENSES/Apache-2.0))
- [img2sdat](https://github.com/xpirt/img2sdat) ([MIT](https://github.com/xpirt/img2sdat/blob/master/LICENSE))
- [platform_build](https://android.googlesource.com/platform/build/) ([Apache-2.0](https://source.android.com/docs/setup/about/licenses))

# Credits & Acknowledgements
NapaOS is made possible thanks to the open-source Android community:
- **[@salvogiangri](https://github.com/salvogiangri)** and the **[UN1CA](https://github.com/salvogiangri/UN1CA)** project for the base ROM build system, framework mods, and patches
- **Valeryn-KSU** for the Galaxy A52 4G KernelSU kernel
- **Samsung Electronics** for the One UI 9.0 / Galaxy S23 base firmware
- **[LineageOS Team](https://www.lineageos.org/)** for the original OTA updater base
- All open-source tool authors, testers, and NapaOS users
