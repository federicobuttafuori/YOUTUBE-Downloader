@echo off
chcp 65001 >nul
setlocal ENABLEEXTENSIONS
title YouTube Video Downloader by yt-dlp

color 03
cls
echo.
echo =============================
echo    YouTube Video Downloader
echo =============================
echo.

:: Prompt the user to enter the YouTube URL
set /p "video_url=Enter the YouTube video URL: "
echo.

:: Check if the URL is empty
if "%video_url%"=="" (
    echo Error: No URL entered. Please try again.
    goto :eof
)

:: Prompt the user for saving location
echo.
echo Where would you like to save the video?
echo   (Press 'B' for "E:\sas\Video\1- B-roll YT" or 'C' for current folder)
set /p "save_choice=Enter your choice (B/C): "

:: Define the target folder based on user choice
set "target_folder=." :: Default to current folder

if /i "%save_choice%"=="B" (
    set "target_folder=E:\sas\Video\1- B-roll YT"
    :: Create the directory if it doesn't exist
    if not exist "%target_folder%" (
        echo Creating directory: "%target_folder%"
        mkdir "%target_folder%"
    )
) else if /i "%save_choice%"=="C" (
    set "target_folder=." :: Current directory
) else (
    echo Invalid choice. Saving to current folder by default.
)

echo.
echo Downloading video from: %video_url% to "%target_folder%"
echo.

:: Use yt-dlp to download the best quality video (prefers mp4)
:: -f "bestvideo[ext=mp4]+bestaudio[ext=m4a]/best[ext=mp4]/best": Prioritizes MP4 video and M4A audio, then falls back to best overall MP4, then best overall.
:: --merge-output-format mp4: Ensures the final merged file is MP4.
:: --output "%target_folder%\%%(title)s.%%(ext)s": Sets the output filename format within the chosen folder
yt-dlp -f "bestvideo[ext=mp4]+bestaudio[ext=m4a]/best[ext=mp4]/best" --merge-output-format mp4 --output "%target_folder%\%%(title)s.%%(ext)s" "%video_url%"

:: Check if the download was successful
if %errorlevel% equ 0 (
    echo.
    echo Video download complete! The video file should be in "%target_folder%".
) else (
    echo.
    echo An error occurred during the download.
    echo Please check your URL, yt-dlp, and ffmpeg installations.
    echo Also ensure "%target_folder%" is a valid and writable path.
)

echo.
pause
endlocal