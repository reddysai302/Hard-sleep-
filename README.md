# Hard Sleep - Safe Scaffold

This repository contains a safe scaffold for the Hard Sleep Flutter app. It intentionally omits unsafe behaviors (like disabling device shutdown, preventing access to power/menu or overriding hardware volume keys).

What this scaffold includes:
- Main Flutter app structure
- Alarm scheduling using android_alarm_manager_plus (exact alarms)
- Alarm trigger screen with three mission types: math, barcode (mobile_scanner), and motion (sensors_plus)
- Audio service that loops and ramps volume (does NOT block hardware keys)
- Basic AdManager wrapper for google_mobile_ads (replace ad unit IDs)
- AndroidManifest with exact alarm and foreground service permissions

Notes / next steps:
- Replace ad unit IDs with your own from AdMob
- Bundle a local alarm sound and update AudioService to play local assets
- Implement platform-specific code to present a full-screen Activity from an alarm callback if desired
- Respect Play Store policies regarding SYSTEM_ALERT_WINDOW and other sensitive permissions — this scaffold does not request those

