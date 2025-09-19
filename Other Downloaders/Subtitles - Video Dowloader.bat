@echo off
setlocal

:: Set the title of the command prompt window
title YouTube Subtitle Downloader

echo.
echo ====================================
echo   YouTube Subtitle Downloader by yt-dlp
echo ====================================
echo.

:: Prompt the user to enter the YouTube URL
set /p "video_url=Enter the YouTube video URL: "
echo.

:: Check if the URL is empty
if "%video_url%"=="" (
    echo Error: No URL entered. Please try again.
    goto :eof
)

echo Downloading subtitles for: %video_url%
echo.

:: Use yt-dlp to download subtitles
:: --write-subs: Write subtitles to disk
:: --all-subs: Download all available subtitles
:: --sub-langs all: Download subtitles for all languages
:: --output "%%(title)s.%%(ext)s": Saves the video (optional, remove if only subs are needed)
:: --skip-download: Skips downloading the video, only downloads subtitles.
yt-dlp --write-subs --all-subs --sub-langs all --skip-download --output "%%(title)s.%%(ext)s" "%video_url%"

:: Check if the download was successful
if %errorlevel% equ 0 (
    echo.
    echo Subtitle download complete! Subtitle files should be in this folder.
) else (
    echo.
    echo An error occurred during subtitle download.
    echo Please check your URL and yt-dlp installation.
)

echo.
pause
endlocal
