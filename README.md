# Nothing-style UI Pack for Windows 10/11

Monochrome black/white, dot-matrix, one red accent (#D71921).

## What's inside
- **Wallpapers/** - 3 generated 4K dot-sphere wallpapers (Dark, Light, Red)
- **Rainmeter/Skins/NothingOS/Clock** - dot-matrix clock with a blinking red colon
- **Rainmeter/Skins/NothingOS/Stats** - CPU / RAM / Disk as 20-dot bars (turn red at 85%+)
- **Install.ps1 / Uninstall.ps1** - dark mode, red accent, left taskbar, wallpaper, widgets
- **Fonts/** - drop Doto + Space Mono here (free lookalikes of Nothing's fonts)

## Install
1. Download Space Mono (and Doto) from Google Fonts into `Fonts/`.
2. Right-click `Install.ps1` > Run with PowerShell. Options: `-Wallpaper Light|Red`, `-SkipApps`.
   If blocked: `Set-ExecutionPolicy -Scope Process Bypass` first.
3. It installs Rainmeter + TranslucentTB through winget, applies the theme, and loads both widgets.

## Finishing touches (manual)
- **TranslucentTB**: set taskbar to *Clear* for the Nothing glass look.
- **Icons**: use a monochrome/outline icon pack; on Win11 right-click shortcut > Properties > Change Icon.
- **Cursor**: Settings > Bluetooth & devices > Mouse > Mouse pointer > *Black* scheme.
- **Lock screen / Start**: Settings > Personalization, choose the same wallpaper; pick *Dark* Start layout.
- **Windows 10**: the TaskbarAl (left align) tweak is Win11-only and is skipped harmlessly.

## Notes
- Changes are per-user (HKCU); no admin needed except winget prompts.
- `Uninstall.ps1` restores light mode and the default blue accent.
- Not affiliated with Nothing Technology Limited.

