# Build and troubleshooting

The original project files are intentionally unchanged. Only the `Debug|Win32` configuration contains the required Windows subsystem, entry point and explicit linker settings.

## Visual Studio setup

Open the included solution (`RacingGameGDI.slnx`) and select Debug / x86. If the solution format is not recognized by your Visual Studio installation, open `RacingGameGDI/RacingGameGDI.vcxproj` directly or add that existing project to a new empty solution.

Check the following properties for **Debug / Win32**.

| Property | Required value |
| --- | --- |
| Configuration Properties → General → Platform Toolset | Installed compatible x86 toolset (original: `v145`) |
| Configuration Properties → Debugging → Working Directory | `$(ProjectDir)` |
| Linker → System → SubSystem | Windows (/SUBSYSTEM:WINDOWS) |
| Linker → Advanced → Entry Point | `main` |
| Linker → Input → Additional Dependencies | `gdi32.lib;user32.lib;kernel32.lib;msimg32.lib;%(AdditionalDependencies)` |

The assembly source also declares `includelib winmm.lib` for audio playback; this dependency is supplied by the Windows SDK and does not need a separate download.

The project already imports the MASM build customizations. If those files are missing, install the C++ build tools and confirm **Build Dependencies → Build Customizations → masm** is checked. The `GraphicsTest.asm` file must have item type **Microsoft Macro Assembler**.

The project was supplied with toolset `v145`, which corresponds to Visual Studio 2026. If using Visual Studio 2022, a local retarget to the available compatible toolset (typically `v143`) may be necessary; build and test after retargeting. No retargeting was applied to the supplied project.

Toolset reference: [Microsoft MSVC Build Tools overview](https://learn.microsoft.com/en-us/cpp/overview/what-s-new-for-msvc?view=msvc-180).

## Common problems

| Problem | What to check |
| --- | --- |
| Missing bitmap at startup | Keep all ten BMP files in the inner project folder and set the debugger working directory to `$(ProjectDir)`. |
| MSB8020 / toolset not found | Install the required toolset or retarget Debug/Win32 to a compatible installed toolset. |
| MASM build customization not found | Install C++ build tools and enable MASM for the project. |
| Unresolved external symbols | Check the original four linker libraries, `winmm.lib` (declared in the assembly source), entry point, subsystem and Win32 architecture. |
| Sound effects are silent | Keep the seven WAV files in the inner project folder, verify the working directory, and check the system audio output and volume. |
| Assembly source not found | Ensure `GraphicsTest.asm` is beside the project file and is included in the project. |
| High score not displayed or saved | Launch from a writable project folder; the game creates `highscore.txt` when a new record is saved. |

## Verify locally before publishing

- [ ] Build Debug / Win32 successfully.
- [ ] Launch the game from Visual Studio and verify that every bitmap loads.
- [ ] Start a race, enter a name, steer and change speed.
- [ ] Verify the countdown, race-start, coin, collision, booster, lap and race-finish sound effects.
- [ ] Pause and resume; return to the menu and verify that playback stops when expected.
- [ ] Complete a race, check the results and proceed to Level 2.
- [ ] Confirm the high-score file is created after a new record.

Generated output and high-score data should not be committed to the repository.
