@echo off
setlocal

rem Create a shortcut to wtalk.exe in the current user's Startup folder,
rem so wtalk starts, minimized, when that user signs in to Windows.
rem Run it from the folder that holds wtalk.exe; running it again
rem replaces the shortcut, e.g. after moving wtalk to another folder.

set "EXE=%~dp0wtalk.exe"
set "DIR=%~dp0"

if not exist "%EXE%" goto missing

powershell -NoProfile -ExecutionPolicy Bypass -Command "$lnk = Join-Path ([Environment]::GetFolderPath('Startup')) 'wtalk.lnk'; $s = (New-Object -ComObject WScript.Shell).CreateShortcut($lnk); $s.TargetPath = $env:EXE; $s.WorkingDirectory = $env:DIR; $s.WindowStyle = 7; $s.Save(); Write-Host ('Created ' + $lnk)"
exit /b %errorlevel%

:missing
echo wtalk.exe not found in %DIR%
echo Build it first, or put this script next to wtalk.exe.
exit /b 1
