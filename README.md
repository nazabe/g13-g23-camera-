# Moto Camera RE (`com.motorola.odm.camera3`)

Reverse engineering workspace for the Motorola Camera APK extracted from the
Moto G13SE / G23 (`penangf`) Android 14 firmware `UHAS34.29-29`.

Work performed with REA (Reverse Engineer Anything) + JADX headless MCP 0.7.1,
plus `apktool` for raw resource/smali decode. Static analysis only; the APK was
never executed or modified.

## Target

| Field | Value |
|---|---|
| APK | `artifacts/MotoCamera/MotoCamera.apk` |
| Package | `com.motorola.odm.camera3` |
| Version | `9.0.30.02` (`versionCode 903001`) |
| min/target SDK | 34 / 34 |
| APK SHA-256 | `15882104601c84a35270264a1ba3baff84c071321bff81b2c0b9238ae9f72293` |
| Size | 73,839,283 bytes |
| DEX files | 10 |
| Native libs | `lib/arm64/libtensorflowlite_jni.so`, `libtensorflowlite_gpu_jni.so` |
| OAT | `oat/arm64/MotoCamera.odex`, `MotoCamera.vdex` |
| Resources | 3005 `res/` entries, 158 `assets/` entries |

Manifest summary: 13 activities, 2 services, 4 receivers, 3 providers.
Exported components include `CameraActivity`, `SecureCameraActivity`,
`SecretCameraActivity`, `SimpleModeCameraActivity`, `ExpendKemengSetting`,
`ProcessProvider`, `DisableCameraReceiver`, `CameraButtonIntentReceiver`,
`CameraLocalChangeReceiver`, `ProfileInstallReceiver`.

## Repository layout

```
artifacts/
  MotoCamera/                  APK, extracted lib/arm64, oat/arm64
  system/etc/permissions/      com.motorola.odm.camera3.xml
evidence/                      REA CLI Evidence JSON (JADX 0.7.1)
apktool/decoded/               apktool --no-src decode (manifest, res values, assets)
apktool/full/                  full apktool decode (resources, smali, assets)
tools/                         jadx-headless-mcp 0.7.1 JAR + SHA-256
```

## REA / JADX setup notes

- Android provider requires `REA_JADX_MCP_JAR` pointing to
  `jadx-headless-mcp-0.7.1-all.jar` and JDK 17+.
- `tools/jadx-headless-mcp.sha256`:
  `6e5eacf500b64292bfb73c49797c1958f6ee44646e43e868039ae7feb573ff75`
  (matches the downloaded JAR).
- The running MCP process in the original session did not inherit the new env
  var, so the Android Evidence files were produced through the REA CLI:
  `node scripts/rea.mjs <command> ...` with `REA_JADX_MCP_JAR` and
  `REA_JADX_HEAP_MIB=3072` exported.
- For MCP Android tools, configure the env var in the MCP server environment
  and restart the server.

## Key findings

### Mode architecture

- `ModuleProxyFactory.getClassName(id)` maps mode IDs to Proxy classes.
- `ModuleProxyFactory.isSupportModuleProxy(id)` only checks that the class
  exists via reflection; it does not check hardware.
- `ModeCreate.initTabModeInfo` adds modes using `isSupportModuleProxy`.
- Default mode order (`ModeCreate.getDefaultSorted`):
  `32,30,0,12,8,/50,11,14,21,31,35,/`
  - 32 slow-motion video, 30 video, 0 photo, 12 bokeh, 8 manual/Pro
  - 50 panorama, 11 night, 14 FourCell/Ultra-Res, 21 dual-view capture,
    31 timelapse, 35 dual-view video
- Editable totals:
  - `getTotalPhoto()` = `0,50,11,12,8,14,21,/`
  - `getTotalVideo()` = `30,31,32,37,35,/`
  - Macro photo (19), ultra-wide photo (20) and ultra-wide video (38) are not
    in the totals. Macro video (37) is in video totals but not in the default
    sorted order.

Mode IDs discovered:

| ID | Proxy | Meaning |
|---|---|---|
| 0 | `AutoPhotoModuleProxy` | Photo |
| 2 | `FilterPhotoMeisheModuleProxy` | Filter |
| 8 | `ManualPhotoModuleProxy` | Pro / Manual |
| 9 | `IntentPhotoModuleProxy` | Intent photo |
| 11 | `NightPhotoModuleProxy` | Night |
| 12 | `BackBokehModuleProxy` | Portrait bokeh |
| 14 | `FourCellModuleProxy` | Ultra-Res / high-resolution |
| 19 | `MacroDistancePhotoModuleProxy` | Macro photo |
| 20 | `UltraWideAnglePhotoModuleProxy` | Ultra-wide photo |
| 21 | `DualViewCaptureModuleProxy` | Dual-view capture |
| 30 | `AutoVideoModuleProxy` | Video |
| 31 | `TimeLapsVideoModuleProxy` | Timelapse |
| 32 | `SlowMotionVideoModuleProxy` | Slow motion |
| 35 | `DualViewVideoModuleProxy` | Dual-view video |
| 37 | `MacroDistanceVideoModuleProxy` | Macro video |
| 38 | `UltraWideAngleVideoModuleProxy` | Ultra-wide video |
| 50 | `WideAnglePanoramaModuleProxy` | Panorama |

### Resource flags (`res/values/bools.xml`)

| Bool | Value |
|---|---|
| `support_48M_setting` | `true` |
| `is_support_four_cell` | `false` (no code reference found outside `R$bool`) |
| `is_support_macro_distance` | `true` |
| `is_support_macro_distance_video` | `true` |
| `support_mode_manual` | `true` |
| `support_special_camera` | `true` |
| `support_back_bokeh` / `support_front_bokeh` | `true` / `true` |
| `support_ultra_wideangle_mode` | `false` |
| `support_ultra_wideangle_video_mode` | `false` |
| `is_support_wide_angle_setting` | `false` |
| `support_high_picturesize` | `true` |
| `support_zoom_4x` | `true` |
| `support_night_scene_detect` | `true` |
| `support_oversea_market` | `false` |

`SpecialCameraPopup.addModeIcon`/`initModeInformation` filter modes by these
bools: Pro (8) requires `support_mode_manual`; Macro photo (19) requires
`is_support_macro_distance`; Macro video (37) requires
`is_support_macro_distance_video`; ultra-wide (20/38) are hidden because their
bools are false; filter (2) depends on `CameraUtil.isOverseaProduct()`. Modes
must also be present in `AnimationManager` `moreLines`.

### Pro (Manual)

- `ManualPhotoModuleProxy` (mode 8) implements Pro: ISO, exposure time, EV,
  white balance and focus controls.
- `support_mode_manual=true`; mode 8 is in the default sorted list.
- Supported settings include PictureSize, Flash, Focus, Zoom, CountDown,
  ExtraFeature, ShutterTrigger, VolumeKey, WaterMark, WideAngle.

### Macro

- `MacroDistancePhotoModuleProxy` (19), `MacroDistanceVideoModuleProxy` (37).
- Strings describe macro focus / 4 cm advice. Bools both `true`.
- Macro photo is absent from `getTotalPhoto()` and default sorted order; macro
  video is in `getTotalVideo()` but absent from default sorted order.
- `SpecialCameraPopup` can display them if they are in `moreLines`; final
  reachability depends on `AnimationManager` mode list construction
  (partially inspected; see pending).

### 50MP / 48MP / Ultra-Res

- The APK contains **no "50MP" string**. It uses **48MP** and **Ultra-Res**
  (`FourCellModuleProxy`, mode 14).
- `SettingsManager.isSupportSetting48M()` reads `R.bool.support_48M_setting`
  (`true`).
- Keys: `KEY_48M = "pref_camera2_48M_key"`,
  `KEY_QCFA = "pref_camera2_qcfa_key"`.
- `getIsSupportedQcfa(cameraId)` reads CameraCharacteristics key
  `org.codeaurora.qcamera3.quadra_cfa.is_qcfa_sensor` and requires byte `1`.
- `getSupportedQcfaDimension()` reads
  `org.codeaurora.qcamera3.quadra_cfa.qcfa_dimension`.
- `getQcfaPrefEnabled()` requires `KEY_QCFA == "enable"`.
- `needRemoveSettingItems` in module proxies keeps `KEY_48M` only when
  `isSupportSetting48M()` is true **and** current module index is 0 (Photo).
- Hypothesis: QCFA characteristic keys are Qualcomm-style while this device is
  MediaTek; if the HAL does not expose them, QCFA/48MP enables may be filtered
  at runtime. Requires runtime/HAL verification.

### Generic multi-OEM codebase

APK includes generic components/packages (`com.hisense.mace`, `com.meicam`,
`com.morphoinc`, `com.sensetime`, `com.panoramagp31`,
`com.motorola.ai.scenerecognition`, etc.) with many features not applicable to
this device.

## Evidence

`evidence/` contains raw REA CLI output (`ok`, `data`, `meta`) with Evidence IDs,
engine/artifact hashes, limitations and coverage. Notable files:

- `android_package.json` — package/manifest Evidence
- `resources.json` — apktool resource/strings projection (partial: 2000 strings)
- `classes_all.json` — complete class-name inventory (5103 names)
- `class_*.json`, `method_*.json`, `refs_*.json` — REA Android class, method and
  reference Evidence

Key decompiled paths:
- `method_ModeCreate_initTabModeInfo.json`
- `method_ModeCreate_getDefaultSorted.json`
- `method_ModuleProxyFactory_getClassName.json`
- `method_SpecialCameraPopup_addModeIcon.json`
- `method_SettingsManager_isSupportSetting48M.json`
- `method_SettingsManager_getIsSupportedQcfa.json`
- `method_FourCellModuleProxy_needRemoveSettingItems.json`
- `method_MacroDistancePhotoModuleProxy_initSupportedSettings.json`
- `method_ManualPhotoModuleProxy_initSupportedSettings.json`

## Pending / unresolved

- Finish `AnimationManager` analysis (`getFirstLines`, `getMoreLines`,
  `createModeTab`, `reCreateModeTab`, `isSupportedModule`, `containsModule`,
  `isModuleInModeTab`) to determine real mode visibility/editing.
- Confirm whether Macro photo (19) is reachable through tab edit/popup.
- Confirm on device whether MTK camera HAL exposes
  `org.codeaurora.qcamera3.quadra_cfa.*` keys; affects 48MP/QCFA behavior.
- Inspect `FourCellModuleProxy.init`, `getPictureSize`, `getCameraID` and
  `CameraUtil.isOverseaProduct()`.
- Verify whether `is_support_four_cell=false` is used via reflection/native code
  despite no smali reference.

## Limitations

- Static analysis only; no execution, no runtime camera/HAL behavior proof.
- OAT/odex/vdex were collected but code analysis used the APK DEX files.
- REA `decode_android_resources` strings list is bounded/partial; full
  `apktool/full` decode is included for complete resource tables.
- APK signature verification was not performed.
