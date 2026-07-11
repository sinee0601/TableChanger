# KakaoTalk Tablet Spoofer (KernelSU module)

A KernelSU module that spoofs the device **model name** so that KakaoTalk
recognizes the device as a tablet and switches to its **tablet (dual-pane) UI**.

## How it works
The device is already a tablet (its screen already meets the size requirement),
but KakaoTalk fails to detect it as one because of its model name. So this module
spoofs **only the model name** — nothing else.

It uses `system.prop` to override `ro.product.model` (and all per-partition
variants) to `SM-X700` (Galaxy Tab S8) via `resetprop`.
DPI, resolution, layout, and `ro.build.characteristics` are left untouched.

## Install
1. Grab `kakao_tablet_spoof.zip` from the [Releases](../../releases) page
   (or build it yourself — see below).
2. Copy the zip to your device.
3. Open the **KernelSU manager app → Modules → Install from storage**, pick the zip.
4. Reboot.
5. Force-stop KakaoTalk (Settings → Apps → KakaoTalk → Force stop) and reopen it.

## Build it yourself
On Windows, from this folder:
```powershell
./build.ps1
```
This produces `kakao_tablet_spoof.zip`. The script writes zip entries with
forward-slash paths and LF line endings, which the module installer requires
(the built-in `Compress-Archive` produces backslash paths that break installation).

## Verify
After reboot, in a terminal (or `adb shell`):
```sh
getprop ro.product.model
```
If it shows `SM-X700`, the spoof is active. Force-stop and reopen KakaoTalk.

## Uninstall
Remove the module from the KernelSU manager module list and reboot.
The original model name is restored.

## Change the spoofed model
Edit `system.prop` (and `service.sh`) and replace `SM-X700` with any tablet model
KakaoTalk recognizes, then rebuild.

## Notes
- Model-name spoofing is intended for the KakaoTalk UI only. Some apps
  (banking, Samsung account, integrity checks) may misbehave when the reported
  model doesn't match the real device. Disable the module if that happens.
- Some ROMs (notably Samsung One UI) re-apply properties late in boot.
  `service.sh` re-forces the model name once boot completes to cover that.

## File layout
| File | Purpose |
|------|---------|
| `module.prop` | Module metadata |
| `system.prop` | Properties auto-loaded via `resetprop` |
| `service.sh` | Re-forces the model name after boot (One UI safeguard) |
| `customize.sh` | Install-time messages and permissions |
| `META-INF/…` | Flashable installer stub |
| `build.ps1` | Packages the zip with forward-slash paths |
