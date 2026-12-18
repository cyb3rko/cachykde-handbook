# A.A.U. (Steam)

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
PROTON_PRIORITY_HIGH=1 PROTON_DXVK_LOWLATENCY=1 STAGING_SHARED_MEMORY=1 PROTON_USE_NTSYNC=1 ENABLE_LAYER_MESA_ANTI_LAG=1 PROTON_NO_WM_DECORATION=1 PROTON_FSR4_UPGRADE=1 PROTON_ENABLE_WAYLAND=1 game-performance mangohud %command%

PROTON_ENABLE_WAYLAND=1 PROTON_USE_NTSYNC=1 DXVK_FRAME_RATE=240 mangohud game-performance %command%
```
