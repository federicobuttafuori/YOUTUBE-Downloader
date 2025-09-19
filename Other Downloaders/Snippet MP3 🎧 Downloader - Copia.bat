@echo off
chcp 65001 >nul
setlocal ENABLEEXTENSIONS
title YouTube MP3 Snippet Downloader by yt-dlp

color 04
cls
echo.
echo =======================================
echo     YouTube MP3 Snippet Downloader
echo =======================================
echo.

:: Prompt the user to enter the YouTube URL or video ID
set /p "video_url=Enter the YouTube video URL or ID (https://www.youtube.com/watch?v=UQQSM0ynGmE or UQQSM0ynGmE): "
echo.

:: Check if the URL is empty
if "%video_url%"=="" (
    echo Error: No URL or ID entered. Please try again.
    pause
    goto :eof
)

:: Prompt the user for the start time
set /p "start_time=Enter the start time (HH:MM:SS, e.g., 00:01:30): "
echo.

:: Check if the start time is empty
if "%start_time%"=="" (
    echo Error: No start time entered. Please try again.
    pause
    goto :eof
)

:: Prompt the user for the end time
set /p "end_time=Enter the end time (HH:MM:SS, e.g., 00:02:45 or 'inf' for end of video): "
echo.

:: Check if the end time is empty
if "%end_time%"=="" (
    echo Error: No end time entered. Please try again.
    pause
    goto :eof
)

set "target_folder=." :: Downloads to the current directory

echo Downloading audio from: %video_url% from %start_time% to %end_time% to the current folder.
echo.

:: Use yt-dlp to download the specific audio segment as MP3
:: -v: Enables verbose output for debugging.
:: --download-sections "*START_TIME-END_TIME": Specifies the time range to download.
:: -x: Extracts audio.
:: --audio-format mp3: Sets the audio format to MP3.
:: --embed-thumbnail: Embeds the video thumbnail as album art (optional).
:: --add-metadata: Adds metadata like title, artist (optional).
:: --force-keyframes-at-cuts: Forces re-encoding for more precise cuts (can be slower).
:: --output "%target_folder%\%%(fulltitle)s_%%(section_start)s-%%(section_end)s.%%(ext)s": Sets the output filename format.
::                                                                         Includes start/end times in filename for clarity.
yt-dlp -v --download-sections "*%start_time%-%end_time%" -x --audio-format mp3 --embed-thumbnail --add-metadata --force-keyframes-at-cuts --output "%target_folder%\%%(fulltitle)s_%%(section_start)s-%%(section_end)s.%%(ext)s" "%video_url%"

:: Check if the download was successful
if %errorlevel% equ 0 (
    echo.
    echo Download complete! The MP3 file should be in "%target_folder%".
) else (
    echo.
    echo An error occurred during the download.
    echo Please check your URL, time range, yt-dlp, and ffmpeg installations.
    echo Also ensure "%target_folder%" is a valid and writable path.
)

echo.
pause
endlocal
