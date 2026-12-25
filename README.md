# VAU7OS Vendor Tree (`vendor/vau7os`)

This repository contains the ROM-level customization layer for **VAU7OS** on the SHIFTphone 8 (`otter`):
- Modern Runtime Resource Overlays (RRO) for `android`, `com.android.systemui`, and `com.android.providers.settings`
- OS makefiles and product definition (`vau7os_otter`)
- Security configurations, component overrides, and privileged permissions
- Offline system applications and system services (`CustomOtterControl`)
- Branding assets (`bootanimation.zip`, wallpapers, and true-black themes)

## Structure

```
vendor/vau7os/
├── AndroidProducts.mk
├── config/
│   ├── common.mk
│   └── vau7os_otter.mk
├── configs/
│   ├── component-override.xml
│   ├── default-permissions-kiwix.xml
│   └── privapp-permissions-vau7os.xml
├── media/
│   └── bootanimation.zip
├── overlay/
│   ├── FrameworkResVau7Os/
│   ├── SystemUIResVau7Os/
│   └── SettingsProviderResVau7Os/
├── apps/
│   ├── Android.bp
│   └── apps.mk
└── manifest/
    └── vau7os.xml
```

## AOSP / LineageOS Integration

This repository is synced to `vendor/vau7os` via `.repo/local_manifests/vau7os.xml`.
Build target:
```bash
lunch vau7os_otter-userdebug
mka bacon
```

