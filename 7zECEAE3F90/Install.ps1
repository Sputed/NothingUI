<#
 Nothing-style UI Pack for Windows 10/11 - Install
 Right-click > Run with PowerShell (no admin needed, except for winget installs prompting UAC)
#>
param([ValidateSet("Dark","Light","Red")][string]$Wallpaper = "Dark",
      [switch]$SkipApps)
$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $MyInvocation.MyCommand.Path

# 1) Apps (Rainmeter for widgets, TranslucentTB for a clean transparent taskbar)
if (-not $SkipApps -and (Get-Command winget -ErrorAction SilentlyContinue)) {
  winget install --id Rainmeter.Rainmeter -e --accept-source-agreements --accept-package-agreements
  winget install --id CharlesMilette.TranslucentTB -e --accept-source-agreements --accept-package-agreements
}

# 2) Fonts: drop any .ttf/.otf from .\Fonts (e.g. Doto, Space Mono) into the user font store
$fontDir = Join-Path $here "Fonts"
if (Test-Path $fontDir) {
  $dest = "$env:LOCALAPPDATA\Microsoft\Windows\Fonts"; New-Item -ItemType Directory -Force $dest | Out-Null
  Get-ChildItem $fontDir -Include *.ttf,*.otf -Recurse | ForEach-Object {
    Copy-Item $_.FullName $dest -Force
    $type = if ($_.Extension -eq ".otf") {"(OpenType)"} else {"(TrueType)"}
    New-ItemProperty "HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Fonts" -Name "$($_.BaseName) $type" -Value (Join-Path $dest $_.Name) -PropertyType String -Force | Out-Null
  }
}

# 3) Dark mode + Nothing red accent (#D71921)
$pers = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize"
Set-ItemProperty $pers AppsUseLightTheme 0 -Type DWord
Set-ItemProperty $pers SystemUsesLightTheme 0 -Type DWord
Set-ItemProperty $pers EnableTransparency 0 -Type DWord   # flat, matte surfaces
$acc = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Accent"
New-Item $acc -Force | Out-Null
$abgr = 0xFF2119D7   # A,B,G,R of D71921
Set-ItemProperty $acc AccentColorMenu ([int]$abgr) -Type DWord
Set-ItemProperty $acc StartColorMenu  ([int]$abgr) -Type DWord
Set-ItemProperty "HKCU:\Software\Microsoft\Windows\DWM" AccentColor ([int]$abgr) -Type DWord
Set-ItemProperty "HKCU:\Software\Microsoft\Windows\DWM" ColorPrevalence 0 -Type DWord

# 4) Taskbar: left-align on Win11, hide Task View/Widgets noise
$adv = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"
Set-ItemProperty $adv TaskbarAl 0 -Type DWord -ErrorAction SilentlyContinue
Set-ItemProperty $adv ShowTaskViewButton 0 -Type DWord -ErrorAction SilentlyContinue
Set-ItemProperty $adv TaskbarDa 0 -Type DWord -ErrorAction SilentlyContinue

# 5) Wallpaper
$wpDir = "$env:USERPROFILE\Pictures\NothingOS"; New-Item -ItemType Directory -Force $wpDir | Out-Null
Copy-Item "$here\Wallpapers\*.png" $wpDir -Force
$wp = Join-Path $wpDir "Nothing-$Wallpaper.png"
Add-Type @"
using System.Runtime.InteropServices;
public class Wp { [DllImport("user32.dll",CharSet=CharSet.Auto)] public static extern int SystemParametersInfo(int a,int b,string c,int d); }
"@
[Wp]::SystemParametersInfo(20,0,$wp,3) | Out-Null

# 6) Rainmeter skins
$skins = "$env:USERPROFILE\Documents\Rainmeter\Skins"
New-Item -ItemType Directory -Force $skins | Out-Null
Copy-Item "$here\Rainmeter\Skins\NothingOS" $skins -Recurse -Force
$rm = "C:\Program Files\Rainmeter\Rainmeter.exe"
if (Test-Path $rm) {
  Start-Process $rm; Start-Sleep 3
  & $rm !RefreshApp; Start-Sleep 2
  & $rm '!ActivateConfig' 'NothingOS\Clock' 'Clock.ini'
  & $rm '!ActivateConfig' 'NothingOS\Stats' 'Stats.ini'
  & $rm '!Move' '120' '120' 'NothingOS\Clock'
  & $rm '!Move' '120' '420' 'NothingOS\Stats'
} else { Write-Warning "Rainmeter not found - install it, then re-run this script." }

# 7) Restart Explorer to apply
Stop-Process -Name explorer -Force
Write-Host "`nDone. Sign out/in once for the accent colour to fully apply." -ForegroundColor Green
