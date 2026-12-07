## ⚠️DISCLAIMER - VIBECODE WARNING⚠️

I have a very limited scripting experience. This script was created by DeepSeek with my prompts. I merely tested it and suggested improvements. 

# Steamdeck Playlist Conversion

Converts your Strawberry (.xspf) playlists into the Steam Deck ones, with proper paths. I haven't tested it on Windows, because I don't use it with Steam Deck.

# Requirements

- Linux OS (I used Mint, not sure about non-deb systems)
- Steam Deck with a MicroSD card
- properly organized and consistent music library - synced between your desktop and Steam Deck ( can be synced with my other script - https://github.com/nickalleye/linux_steamdeck_music_sync )
- Strawberry Music Player (freeware) - both on Desktop Linux and on Steam Deck

# Setup Guide

1) Create an xspf playlist in Strawberry on your desktop and save it locally
2) Place the sdplaylistconvert.sh file into the local folder with your xspf playlists
3) Open it in any text editor and replace the basic paths with the proper ones (lines 40 and 41)
4) Save the file
5) Make sure the new path is valid - you can use the sync script to streamline it
6) Right-click on the folder with this script and click "open in terminal"
7) Type ./steamdeckplaylistconversion.sh in the terminal window
8) Copy (or sync) the resulting sd_ files into your Steam Deck SD Card
9) Open Strawberry on your steam deck and import the new playlist file
