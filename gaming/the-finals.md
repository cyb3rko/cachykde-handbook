# The Finals (Steam)

## Launch Options

```bash
# PROTON_USE_EAC_LINUX=1: Enables Linux-native support for Easy Anti-Cheat.
# PROTON_PRIORITY_HIGH=1: Sets the game process to higher CPU scheduling priority.
# PROTON_DXVK_LOWLATENCY=1: Reduces frame queuing for lower input lag.
# STAGING_SHARED_MEMORY=1: Optimizes memory communication between the game and Wine.
# PROTON_USE_NTSYNC=1: Uses modern kernel primitives for better frame pacing.
# ENABLE_LAYER_MESA_ANTI_LAG=1: Reduces input lag via Mesa drivers (AMD/Intel).
# PROTON_NO_WM_DECORATION=1: Removes window borders/title bars.
# PROTON_FSR4_UPGRADE=1: Enables FSR 4 upscaling for better performance/quality.
# PROTON_ENABLE_WAYLAND=1: Runs the game via the Wayland protocol instead of XWayland.
PROTON_USE_EAC_LINUX=1 PROTON_PRIORITY_HIGH=1 PROTON_DXVK_LOWLATENCY=1 STAGING_SHARED_MEMORY=1 PROTON_USE_NTSYNC=1 ENABLE_LAYER_MESA_ANTI_LAG=1 PROTON_NO_WM_DECORATION=1 PROTON_FSR4_UPGRADE=1 PROTON_ENABLE_WAYLAND=1 game-performance mangohud %command%
```

## Video Settings

- Bordless Fullscreen
- VSync: Off
- AMD Anti-Lag 2: Off
- Frame Rate Limit: 240 FPS
- Upscaled Resolution: 100%
- Resolution Scaling Method: AMD FSR
- AMD FSR Quality: Performance
- FOV: 95
- Motion Blur: Off
- Lens Distortion: On
- Ray Tracing: Static
- Overall Quality Level: High
