# x86 Assembly Racing Game

A 2D, continuously scrolling racing game written in **32-bit x86 Assembly (MASM)**, using the Windows API and GDI for graphical rendering, with event-driven sound effects. Developed as a Computer Organization and Assembly Language (COAL) semester project at FAST-NUCES Islamabad.

The project demonstrates how an event-driven graphical application, real-time game logic, collision detection and persistent scoring can be implemented directly in assembly language.

## Game features

- Two racing levels with different track widths and obstacle counts.
- One keyboard-controlled player and four computer-controlled opponents with randomized lane changes.
- A three-lap race format with automatic forward movement and adjustable speed.
- Randomly placed coins, obstacles and speed boosters.
- Collision and boundary penalties, temporary speed changes and position-based scoring.
- Main menu, instructions, player registration, countdown, pause/resume and race results.
- Live HUD with player name, level, lap and score; final standings and race statistics.
- Seven WAV sound effects for game events, played asynchronously via the Windows Multimedia API.
- Persistent high-score storage using Windows file APIs.
- Continuous track scrolling, bitmap sprites, double-buffered GDI rendering and aspect-ratio-preserving window resizing.

## Original track artwork

| Level 1 | Level 2 |
| :---: | :---: |
| <img src="docs/images/level-1-track.png" alt="Original Level 1 track bitmap" width="400"> | <img src="docs/images/level-2-track.png" alt="Original Level 2 track bitmap" width="400"> |
| Wider track, 24 coins and 9 obstacles | Narrower track, 42 coins and 18 obstacles |

These PNG previews are converted directly from the original game bitmaps; they are not gameplay screenshots. Both levels include six speed boosters.

## Technologies

| Technology | Purpose |
| --- | --- |
| x86 Assembly (MASM) | Game logic, data management, arithmetic and control flow |
| Win32 API | Windows, keyboard input, timers, events and file I/O |
| Windows GDI | Bitmap drawing, text rendering, scrolling and off-screen frame composition |
| Windows Multimedia (WinMM) | Asynchronous WAV playback using `PlaySoundA` |
| Visual Studio / MSBuild | Assembly, linking and running the Windows application |

The graphical version does not require the Irvine32 library.

## Sound effects

The game calls the Win32 multimedia function `PlaySoundA` through a dedicated assembly procedure (`PlayEffect`). Sounds are played asynchronously so gameplay is not blocked during playback.

| Audio file | Event |
| --- | --- |
| `sfx_countdown.wav` | Countdown begins and each displayed second changes |
| `sfx_start.wav` | Race begins |
| `sfx_coin.wav` | Player collects a coin |
| `sfx_collision.wav` | Player hits an obstacle, another car or the track boundary |
| `sfx_boost.wav` | Player collects a speed booster |
| `sfx_lap.wav` | Player completes a non-final lap |
| `sfx_finish.wav` | Race ends |

Playback stops when pausing, returning to the menu or closing the window. The game uses short PCM WAV files; missing audio files are silent rather than substituting a default system sound.

## How it works

1. **Initialization:** Load the ten bitmap assets, read any saved high score, create the game window and start the timer.
2. **Race setup:** Select the level, initialize cars, generate objects and begin the countdown.
3. **Game update:** Process input, update speed timers and vehicle positions, check collisions and collect items.
4. **Rendering:** Draw the scrolling background, cars, objects and HUD into an 800 × 600 off-screen canvas, then scale it to the window while preserving the aspect ratio.
5. **Results:** When the first car finishes three laps, rank the remaining cars by track progress, award bonuses and save a new high score when applicable.

### Scoring

| Action | Points |
| --- | ---: |
| Collect a coin | +10 |
| Complete a lap | +50 |
| Hit another car | -15 |
| Hit an obstacle | -10 |
| Hit the track boundary | -5 |
| Finishing position bonus (1st–5th) | +200 / +150 / +100 / +50 / 0 |

## Getting started

### Requirements

- Windows 10 or 11.
- Visual Studio 2026 with **Desktop development with C++**, the MSVC x86 build tools and a Windows SDK. The supplied project is configured for platform toolset `v145`.
- Microsoft Macro Assembler (`ml.exe`), provided by the C++ build tools.

### Build and run

1. Clone the repository or download and extract its ZIP.
2. Open `RacingGameGDI.slnx` in Visual Studio.
3. Select **Debug** and **x86** (the project's configuration is `Debug|Win32`). Do not select x64 or Release: the original link settings are configured for Debug/Win32.
4. Right-click the project, choose **Properties → Configuration Properties → Debugging**, and set **Working Directory** to `$(ProjectDir)`.
5. Build with **Ctrl + Shift + B**.
6. Run with **Ctrl + F5**, or use **F5** to debug.

Keep all ten BMP files and all seven WAV files beside the `RacingGameGDI.vcxproj` file. The game uses relative paths to locate them. The assembly source includes `winmm.lib` directly, so no third-party audio library is required.

If you use an older Visual Studio version, refer to [build troubleshooting](docs/build.md) for toolset and linker configuration. This is a native Windows application; it does not run directly on Linux or macOS.

## Controls

| Screen / key | Action |
| --- | --- |
| Main menu: 1 / 2 / 3 | Start / instructions / quit |
| Registration: Enter | Confirm player name |
| A / D | Steer left / right |
| W / S | Increase / decrease speed |
| P | Pause / resume |
| X / Esc | Return to menu during the race |
| Pause: 1 / 2 | Resume / return to menu |
| Results: 1 / 2 / 3 | Next level (after Level 1) / race again / cancel |

## Repository structure

```text
x86-assembly-racing-game/
├── README.md
├── .gitignore
├── RacingGameGDI.slnx
├── RacingGameGDI/
│   ├── GraphicsTest.asm
│   ├── RacingGameGDI.vcxproj
│   ├── RacingGameGDI.vcxproj.filters
│   ├── scroll_level1.bmp
│   ├── scroll_level2.bmp
│   ├── red.bmp
│   ├── blue.bmp
│   ├── green.bmp
│   ├── yellow.bmp
│   ├── cyan.bmp
│   ├── coin.bmp
│   ├── obstacle.bmp
│   ├── booster.bmp
│   ├── sfx_boost.wav
│   ├── sfx_coin.wav
│   ├── sfx_collision.wav
│   ├── sfx_countdown.wav
│   ├── sfx_finish.wav
│   ├── sfx_lap.wav
│   └── sfx_start.wav
└── docs/
    ├── build.md
    └── images/
        ├── level-1-track.png
        └── level-2-track.png
```

The assembly source and original BMP/WAV assets are kept in their original project directory to preserve the game's existing asset-loading behavior. Visual Studio caches, build outputs and locally saved high scores are excluded.

## Key learning outcomes

- Register-level programming and procedure-based design.
- Array indexing, state management and collision detection.
- Interfacing with native Windows APIs from assembly.
- Timer-driven simulation and graphical rendering.
- File handling for persistent game data.

## Author

**Aftab Nafees** — BS Artificial Intelligence, FAST-NUCES Islamabad  
Computer Organization and Assembly Language (COAL) semester project
