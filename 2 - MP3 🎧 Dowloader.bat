@echo off
chcp 65001 >nul
setlocal ENABLEEXTENSIONS
title YouTube MP3 Downloader by yt-dlp

color 0c
cls
echo.
echo ==========================
echo   YouTube MP3 Downloader
echo ==========================
echo.

:: Prompt the user to enter the YouTube URL
set /p "video_url=Enter the YouTube video URL: "
echo.

:: Check if the URL is empty
if "%video_url%"=="" (
    echo Error: No URL entered. Please try again.
    goto :eof
)

:: Set the target folder (default: current folder)
set "target_folder=."

echo.
echo Downloading audio from: %video_url% to "%target_folder%"
echo.

:: Use yt-dlp to download and convert to MP3
:: --no-playlist: Ensures only the single video from the URL is downloaded, even if it's part of a playlist.
:: -x: Extract audio
:: --audio-format mp3: Specify MP3 format
:: --embed-thumbnail: Embeds the video thumbnail as album art (optional, remove if not desired)
:: --add-metadata: Adds metadata like title, artist (optional)
:: --output "%target_folder%\%%(title)s.%%(ext)s": Sets the output filename format within the chosen folder
yt-dlp --no-playlist -x --audio-format mp3 --embed-thumbnail --add-metadata --output "%target_folder%\%%(title)s.%%(ext)s" "%video_url%"

:: Check if the download was successful
if %errorlevel% equ 0 (
    echo.
    echo Download complete! The MP3 file should be in "%target_folder%".
) else (
    echo.
    echo An error occurred during the download.
    echo Please check your URL, yt-dlp, and ffmpeg installations.
    echo Also ensure "%target_folder%" is a valid and writable path.
)

echo.
pause
endlocal
