# SimBox

A retro-styled desktop jukebox and playlist player ported from a 25-year-old Borland C++ Builder 3 Windows application to modern C++17 and Qt 5.

![SimBox Screenshot](docs/simboxcp.png)

## Features

- **Multi-Format Audio Playback:** Plays `.mp3`, `.wav`, and `.mid` / `.midi` files via `QMediaPlayer`.
- **Classic Jukebox Interface:** Custom click-through window mask (`setMask`), draggable frameless skin, scrolling song-title marquee, elapsed/total time readouts, and 20-track paginated song cards with hover
- **Select Buttons:** Allows skipping songs without having to edit the playlist. 

tooltips.
- **Stereo LED VU Meters:** Real-time PCM peak metering (`QAudioProbe`) across 13 left and 13 right LEDs with:
  - **Bar**, **Dot**, and **Off** display modes
  - Configurable **phosphor ghost tails**
  - **Cyan peak-hold** markers with pause and smooth falloff
  - Adjustable refresh rate (`5–500 ms`)
- **Playlist Management:**
  - Load and save standard `.m3u` playlists alongside `.sel` track-selection sidecar files
  - Built-in dual-pane **Playlist Editor** for browsing folders and reordering tracks
  - **Loop**, **Randomize Loop**, and **Randomize Now** shuffle controls
  - Direct `.m3u` launch via command-line argument or desktop file association
- **Persistent Settings:** Automatically remembers window position, last browsed music/playlist folders, LED effects, and playback preferences via `QSettings`.

## Controls

| Action | Control |
| :--- | :--- |
| **Move Window** | Left-click and drag anywhere on the jukebox body |
| **Main Menu** | Right-click anywhere on the jukebox body |
| **LED Display Menu** | Right-click the red LED band at the top |
| **Play Track** | Double-click any populated song card |
| **Add Files** | Double-click an empty song card (or use *Open Files...* in the menu) |
| **Toggle Track Selection** | Click the selection button next to a song card |
| **Flip Pages** | Click the left/right page arrows at the top of the arch |

## Building on Ubuntu / Debian

### 1. Install Dependencies
```bash
sudo apt update
sudo apt install build-essential qt5-qmake qtbase5-dev qtmultimedia5-dev \
                 libqt5multimedia5-plugins gstreamer1.0-libav \
                 gstreamer1.0-plugins-base gstreamer1.0-plugins-good
```
*(Optional: Install `gstreamer1.0-plugins-bad` and `fluid-soundfont-gm` if you want General MIDI `.mid` playback.)*

### 2. Compile & Run
```bash
git clone https://github.com/Spiderbox/SimBox.git
cd SimBox
qmake
make
./Simbox
```

### Launching `.m3u` Playlists Directly
You can pass a playlist path on the command line:
```bash
./Simbox /path/to/playlist.m3u
```

## Cross-Compiling for Windows (MXE)
SimBox compiles cleanly into a standalone static Windows `.exe` using [MXE](https://mxe.cc):
```bash
i686-w64-mingw32.static-qmake-qt5
make
```

## History
Originally written in Borland C++ Builder 3 around 1999–2001 using raw Win32 `waveInOpen` audio capture buffers, polygon window regions (`CreatePolygonRgn`), and the Windows Registry. Rebuilt in 2026 in C++17 / Qt 5 for Linux and cross-platform desktop use.
