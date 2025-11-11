@echo off
title DISABLE ANIMATIONS - BEAST PERFORMANCE MODE
color 0E

:: ============================
:: ADMIN CHECK
:: ============================
net session >nul 2>&1
if %errorLevel% NEQ 0 (
    echo ❌ Please run this file as Administrator!
    pause
    exit
)

echo ===============================================
echo ⚡ DISABLING WINDOWS ANIMATIONS & VISUAL LAG
echo ===============================================
timeout /t 1 >nul

:: --- Disable Transparency & Blur
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency /t REG_DWORD /d 0 /f >nul

:: --- Disable Taskbar Animations & Peek
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarAnimations /t REG_DWORD /d 0 /f >nul
reg add "HKCU\Software\Microsoft\Windows\DWM" /v EnableAeroPeek /t REG_DWORD /d 0 /f >nul

:: --- Disable Menu / Tooltip / ComboBox Animations
reg add "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d 0 /f >nul
reg add "HKCU\Control Panel\Desktop\WindowMetrics" /v MinAnimate /t REG_SZ /d 0 /f >nul
reg add "HKCU\Control Panel\Desktop" /v UserPreferencesMask /t REG_BINARY /d 90,12,03,80,10,00,00,00 /f >nul

:: --- Disable Cursor Shadow, Tooltip Fade
reg add "HKCU\Control Panel\Desktop" /v CursorShadow /t REG_SZ /d 0 /f >nul
reg add "HKCU\Control Panel\Desktop" /v TooltipAnimation /t REG_SZ /d 0 /f >nul

:: --- Disable DWM Animations & Live Thumbnails
reg add "HKCU\Software\Microsoft\Windows\DWM" /v EnableAnimations /t REG_DWORD /d 0 /f >nul
reg add "HKCU\Software\Microsoft\Windows\DWM" /v AlwaysHwndInput /t REG_DWORD /d 1 /f >nul
reg add "HKCU\Software\Microsoft\Windows\DWM" /v UseDwmComposition /t REG_DWORD /d 0 /f >nul
reg add "HKCU\Software\Microsoft\Windows\DWM" /v ForceEffectMode /t REG_DWORD /d 0 /f >nul

:: --- Disable Shadows, Fade, and Thumbnails in Performance Options
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" /v VisualFXSetting /t REG_DWORD /d 2 /f >nul

:: --- Apply “Adjust for best performance” globally
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" /v VisualFXSetting /t REG_DWORD /d 2 /f >nul
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v ListviewAlphaSelect /t REG_DWORD /d 0 /f >nul
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v ListviewShadow /t REG_DWORD /d 0 /f >nul
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v ListviewWatermark /t REG_DWORD /d 0 /f >nul

:: --- Restart Explorer to apply instantly
taskkill /f /im explorer.exe >nul 2>&1
start explorer.exe >nul 2>&1

echo.
echo ===============================================
echo ✅ ALL ANIMATIONS & EFFECTS DISABLED
echo 🚀 UI Lag Removed - Instant Window Response
echo ⚡ Beast-Mode Visual Performance Active
echo ===============================================
pause
exit
