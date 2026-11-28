# Restore Windows defaults (light mode, default blue accent) and remove widgets
$pers = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize"
Set-ItemProperty $pers AppsUseLightTheme 1 -Type DWord
Set-ItemProperty $pers SystemUsesLightTheme 1 -Type DWord
Set-ItemProperty $pers EnableTransparency 1 -Type DWord
$blue = [int]0xFFD47800
Set-ItemProperty "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Accent" AccentColorMenu $blue -Type DWord
Set-ItemProperty "HKCU:\Software\Microsoft\Windows\DWM" AccentColor $blue -Type DWord
Set-ItemProperty "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" TaskbarAl 1 -Type DWord -ErrorAction SilentlyContinue
$rm = "C:\Program Files\Rainmeter\Rainmeter.exe"
if (Test-Path $rm) { & $rm '!DeactivateConfig' 'NothingOS\Clock'; & $rm '!DeactivateConfig' 'NothingOS\Stats' }
Remove-Item "$env:USERPROFILE\Documents\Rainmeter\Skins\NothingOS" -Recurse -Force -ErrorAction SilentlyContinue
Stop-Process -Name explorer -Force
Write-Host "Reverted. Pick any wallpaper you like in Settings > Personalization." -ForegroundColor Green
