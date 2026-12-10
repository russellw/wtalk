# wtalk
Windows voice input using a local Whisper model running on CPU.

## What it does
wtalk is a simple Windows program with a text box and two buttons. Record your speech, stop when done, and the transcription appears in the text box. Cut the text to the clipboard to paste it wherever you need it.

## Dependencies
- [whisper.cpp](https://github.com/ggerganov/whisper.cpp) cloned alongside this repo, so that `whisper.cpp` and `wtalk` share a parent directory
- The `base.en` model: wtalk looks for `ggml-base.en.bin` next to `wtalk.exe` first, then falls back to `..\whisper.cpp\ggml-base.en.bin` relative to `wtalk.exe`, which is the whisper.cpp checkout when the exe is in the project directory. Download it from [Hugging Face](https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-base.en.bin).
- Visual Studio (for the MSVC compiler)

## Building
From a VS developer command prompt in the repo directory:
```
build.bat
```

whisper.cpp must be built first as a static library with the static CRT:
```
cd ..\whisper.cpp
rmdir /s /q build
cmake -B build -DWHISPER_BUILD_EXAMPLES=ON -DBUILD_SHARED_LIBS=OFF "-DCMAKE_CXX_FLAGS_RELEASE=/MT /O2 /Ob2 /DNDEBUG" "-DCMAKE_C_FLAGS_RELEASE=/MT /O2 /Ob2 /DNDEBUG"
cmake --build build --config Release
```

## Usage
| Action | Button | Shortcut |
|---|---|---|
| Raise window and start/stop recording | Record / Stop | Numpad + or F10 (global) |
| Copy text to clipboard and clear, then minimize | Cut to Clipboard | F12 |

Transcription runs on a background thread so the UI stays responsive while the model processes audio.

## Starting with Windows
Run `add-to-startup.bat` from the folder that holds `wtalk.exe`. It puts a shortcut in your Startup folder, so wtalk starts minimized each time you sign in, ready for Numpad + or F10. It needs no administrator rights. To undo it, delete `wtalk.lnk` from the folder that opens when you type `shell:startup` in the Run dialog (Win+R).
