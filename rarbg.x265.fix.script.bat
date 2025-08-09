@echo off
setlocal enabledelayedexpansion

REM Set the base folder here
set "BASE_DIR=C:\Path\To\Movies"

REM Loop through all subfolders ending in x265-RARBG
for /d %%D in ("%BASE_DIR%\*x265-RARBG") do (
    pushd "%%D"

    REM Find the mp4 file
    for %%F in (*.mp4) do (
        set "MP4_FILE=%%F"
    )

    REM Start building the mkvmerge command
    set "CMD="C:\Program Files\MKVToolNix\mkvmerge.exe" -o "output.mkv" "!MP4_FILE!""

    REM Add all .en.srt files
    for %%S in (*.en.srt) do (
        set "CMD=!CMD! --language 0:eng "%%S""
    )

    REM Add all .nl.srt files
    for %%S in (*.nl.srt) do (
        set "CMD=!CMD! --language 0:nld "%%S""
    )

    REM Run the command
    echo Running: !CMD!
    call !CMD!

    REM If mkvmerge was successful, remove old files
    if exist "output.mkv" (
        del "!MP4_FILE!"
        del *.en.srt
        del *.nl.srt
        REM Rename output.mkv to match original .mp4
        set "MKV_NAME=!MP4_FILE:.mp4=.mkv!"
        ren "output.mkv" "!MKV_NAME!"
        echo Remuxed and cleaned up: %%D
    ) else (
        echo Failed to remux: %%D
    )

    popd
)

echo Done.
pause
