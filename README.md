<p align="center">
  <img src=".github/nu0va_banner.svg" alt="NU0VA 1.0 Genesis Banner" width="100%" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Version-v1.0%20Genesis-2563EB?style=for-the-badge" alt="Version v1.0 Genesis" />
  <img src="https://img.shields.io/badge/Android-17%20%2F%20One%20UI%209.0-0F172A?style=for-the-badge" alt="Android 17 / One UI 9.0" />
  <img src="https://img.shields.io/badge/Device-Galaxy%20A72%20(a72q)-1E40AF?style=for-the-badge" alt="Galaxy A72 a72q" />
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-GPL--3.0-EA580C?style=for-the-badge" alt="GPL-3.0 License" /></a>
</p>

<p align="center">
  <strong>NU0VA</strong> (<em>v1.0 Genesis</em>) is an independent, community-driven custom One UI 9.0 (Android 17) firmware for the Samsung Galaxy A72 (<code>a72q</code>), maintained by <strong>i425</strong>.
</p>

<p align="center">
  <a href="https://github.com/i-425/UN1CA_i425/releases">Downloads &amp; Releases</a> •
  <a href="https://github.com/i-425/UN1CA_i425/issues">Bug Reports</a>
</p>

---

## About NU0VA

**NU0VA** is an unofficial, independent fork carrying forward the open-source legacy of **UN1CA** and **UN1CA_SM7125** on Android 17 / One UI 9.0 for the Qualcomm SM7125 platform — currently focused on the **Samsung Galaxy A72 (`SM-A725F` / `SM-A725M`, `a72q`)**.

* **Independent branding:** NU0VA is **not** affiliated with, endorsed by, or maintained by the original UN1CA team.
* **Transparency:** NU0VA is an early-stage (`v1.0 Genesis`) community project developed with AI-assisted debugging and patch analysis, verified on real Galaxy A72 hardware before release. All upstream Git history, commit authorship, and GPL-3.0 licensing are preserved intact.
* **Free & Open Source:** NU0VA is and will always remain completely free.

---

## Base & Device Support

| Field | Value |
| :--- | :--- |
| **ROM Name** | NU0VA `v1.0 Genesis` (`1.0.0-i425`) |
| **Active Branch** | `seventeen-a72q` |
| **Android / One UI** | Android 17 / One UI 9.0 |
| **Source Firmware** | Samsung Galaxy S23 (`SM-S911B`) |
| **Supported Device** | Samsung Galaxy A72 (`a72q` — `SM-A725F` / `SM-A725M`) |
| **Maintainer** | `i425` |

---

## Key Features & `a72q` Fixes

### Core One UI 9.0 Features
* Based on Galaxy S23 One UI 9.0 (Android 17) firmware adapted for SM7125
* EROFS-powered system partitions
* Galaxy AI features (Audio Eraser, Now Brief, Photo Assist, Object/Shadow/Reflection Eraser, Image Clipper, Media Context Analyzer, SketchBook)
* Native live blur, high-end animations, AOD clock transitions, and adaptive refresh rate support
* Debloated system services with Dual Messenger for all apps, custom FlipFont support, Outdoor mode, and auto PIN confirm
* Integrated **KnoxPatch** and **BluetoothLibraryPatcher**
* Extra CSC features enabled (Call recording, Hiya, network speed in status bar)

### NU0VA Settings & `a72q` Additions
* **Android 17 KeyMint 5.0 & ECDSA-only Keybox support** (`KeyboxImitationHooks` + `SecSettings` validation)
* **Play Integrity Fix (PIF)** with `FIRST_API_LEVEL` fallback for JSON and `.prop` custom imports
* **SM7125 Audio / SoundTrigger fix:** `FakeSoundTriggerHal` enabled on `a72q` to prevent `audioserver` deadlocks, mic dropouts, and system lag
* **NU0VA Settings** (`Spoof`, `UI`, and `Extra` menus): live blur toggle, launcher animation type, Vulkan renderer toggle, Hide My Applist, hide developer status, allow app downgrade, disable low target SDK block, secure screenshots, and unlimited Google Photos backup toggle

---

## Flashing Instructions

1. Ensure your Galaxy A72 (`a72q`) has an unlocked bootloader running Android 14 stock firmware or newer with TWRP / OrangeFox recovery installed.
2. Download the latest signed ROM ZIP from [Releases](https://github.com/i-425/UN1CA_i425/releases) and verify its **SHA-256** checksum.
3. **Clean install (first time / switching ROMs):** Flash the full `NU0VA_*.zip` in recovery, **Format Data**, and reboot.
4. **Updating from a previous NU0VA build:** Flash the matching incremental update ZIP (or full ZIP) **without** wiping Data, then reboot.

---

## Building From Source

NU0VA inherits the upstream build system. On Ubuntu / Linux Mint with required build dependencies installed:

~~~bash
git clone --single-branch -b seventeen-a72q --recursive https://github.com/i-425/UN1CA_i425.git NU0VA
cd NU0VA
source ./buildenv.sh a72q
./scripts/download_fw.sh
./scripts/extract_fw.sh
./scripts/make_rom.sh
./scripts/build_flashable_zip.sh out/a72q_*-target_files.zip
~~~

---

## Licensing

This project is licensed under the **GNU General Public License v3.0 (GPL-3.0-or-later)** — see [LICENSE](LICENSE).

External dependencies included in the build toolchain carry their own respective licenses:
* [`android-tools`](https://github.com/nmeum/android-tools) — Apache License 2.0
* [`apktool`](https://github.com/iBotPeaches/Apktool) — Apache License 2.0
* [`erofs-utils`](https://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs-utils.git) — dual-licensed (GPL-2.0, Apache-2.0)
* [`img2sdat`](https://github.com/xpirt/img2sdat) — MIT License
* [`platform_build`](https://android.googlesource.com/platform/build) (`ext4_utils`, `f2fs_utils`, `signapk`) — Apache License 2.0

---

## Credits & Attribution

Full credit for the build framework, SM7125 bringup, and Android 17 / One UI 9.0 foundation belongs to the original authors:

* **[@salvogiangri](https://github.com/salvogiangri)** — Creator of the original [UN1CA](https://github.com/salvogiangri/UN1CA) project and build system
* **[@matei9](https://github.com/matei9) (`TestaMic`)** — [`UN1CA_SM7125`](https://github.com/matei9/UN1CA_SM7125) `seventeen` base, SM7125 device bringup, single-algorithm keybox support, and `SecSettings` ECDSA keybox validation
* **[@pascua28](https://github.com/pascua28)** — One UI 9 / Android 17 patches, ValerynKernel, legacy codecs, and SELinux support
* **[@kusti420](https://github.com/kusti420)** — Android 17 Play Integrity Fix updates, Secure Wi-Fi keystore preservation, and SM7125 optical FOD patches
* **[@Ats0c_](https://github.com/Ats0c_)** — `KeyboxImitationHooks` base and BoringSSL self-test handling
* **@frostg012**, **@ata-kaner**, **@Tava_Mon97** — SM7125 kernel, DVFS, and 32-bit WFD Smart View patches
* **Original UN1CA Contributors & Inspiration:** `ShaDisNX255`, `DavidArsene`, `paulowesll`, `Simon1511`, `ananjaser1211`, `Fede2782`, `iDrinkCoffee`, `RisenID`, the **LineageOS Team** (OTA updater base), and all upstream UN1CA contributors and testers
