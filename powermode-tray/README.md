# [powermode-tray](https://chocolatey.org/packages/powermode-tray)

A tiny system tray utility to switch Windows 11 power modes (Balanced / Best Performance / Best Power Efficiency) from the system tray. Pure Win32, a single small executable with no runtime dependencies.

## Features

- Switch between Balanced, Best Performance and Best Power Efficiency from the tray
- Check mark and tray icon reflect the currently active power mode
- Detects Windows Energy Saver and disables manual switching while it is active

## Package Parameters

- `/AutoStart` - Launch powermode-tray automatically when any user logs in to Windows (creates a shortcut in the common Startup folder).

Example: `choco install powermode-tray --params "'/AutoStart'"`

To keep the parameter on upgrades, enable the feature once: `choco feature enable -n=useRememberedArgumentsForUpgrades`

## Notes

- This software uses undocumented `powrprof.dll` APIs. Some security products may flag it as potentially dangerous.
- Run `powermode-tray` after installation to start the tray icon.

**NOTE**: This is an automatically updated package. If you find it is out of date by more than a week, please contact the maintainer(s) and let them know the package is no longer updating correctly.
