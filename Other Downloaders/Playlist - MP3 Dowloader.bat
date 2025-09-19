@echo off
setlocal

:: Set the title of the command prompt window
title YouTube Playlist Audio Downloader

echo.
echo ===========================================
echo   YouTube Playlist Audio Downloader by yt-dlp
echo ===========================================
echo.

:: Prompt the user to enter the YouTube Playlist URL
set /p "playlist_url=Enter the YouTube Playlist URL: "
echo.

:: Check if the URL is empty
if "%playlist_url%"=="" (
    echo Error: No URL entered. Please try again.
    goto :eof
)

echo Downloading audio from playlist: %playlist_url%
echo.

:: Use yt-dlp to download audio from a playlist
:: -x: Extract audio
:: --audio-format mp3: Specify MP3 format
:: --embed-thumbnail: Embeds the video thumbnail as album art (optional)
:: --add-metadata: Adds metadata like title, artist (optional)
:: --output "%%(playlist_title)s/%%(playlist_index)s - %%(title)s.%%(ext)s": Saves to a subfolder named after the playlist, with index and title.
:: --yes-playlist: Confirms that the URL is a playlist.
yt-dlp -x --audio-format mp3 --embed-thumbnail --add-metadata --output "%%(playlist_title)s/%%(playlist_index)s - %%(title)s.%%(ext)s" --yes-playlist "%playlist_url%"

:: Check if the download was successful
if %errorlevel% equ 0 (
    echo.
    echo Playlist audio download complete!
) else (
    echo.
    echo An error occurred during the download.
    echo Please check your URL, yt-dlp, and ffmpeg installations.
)

echo.
pause
endlocal
