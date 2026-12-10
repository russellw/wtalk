@echo off
setlocal

rem Build whisper.cpp as a static library with the static CRT, as wtalk needs.
rem whisper.cpp is expected next to this project, in its parent directory.
rem Run from a VS developer command prompt, with cmake on the path.

for %%i in ("%~dp0..") do set "WHISPER=%%~fi\whisper.cpp"

if not exist "%WHISPER%\CMakeLists.txt" goto missing

pushd "%WHISPER%"
if exist build rmdir /s /q build
cmake -B build -DWHISPER_BUILD_EXAMPLES=ON -DBUILD_SHARED_LIBS=OFF "-DCMAKE_CXX_FLAGS_RELEASE=/MT /O2 /Ob2 /DNDEBUG" "-DCMAKE_C_FLAGS_RELEASE=/MT /O2 /Ob2 /DNDEBUG"
if errorlevel 1 goto failed
cmake --build build --config Release
if errorlevel 1 goto failed
popd
exit /b 0

:failed
popd
echo whisper.cpp build failed
exit /b 1

:missing
echo whisper.cpp not found at %WHISPER%
echo Clone https://github.com/ggerganov/whisper.cpp next to this project.
exit /b 1
