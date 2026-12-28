# Planet Jazz - Planet Disco Balls (Amiga A500 Intro Source)

## What is it?

This is the 68000 assembler source code for the Planet Jazz ["Planet Disco Balls"](https://www.pouet.net/prod.php?which=88532) intro.

It consists of a very cut down Windows build environment based on the [Lemon toolchain](https://www.pouet.net/prod.php?which=65625) by Hannibal.

**28 December 2026** — Updated the Windows toolchain, build scripts and VSCode setup for modern VASM/WinUAE. The original demo’s assembly source and include files remain unchanged.

## License

The original source code (Under the Projects folder) is under the MIT license. This does not refer to any other tools and utilties that are included such as WinUAE/VASM, etc (Toolchain and WinUAE folders). Those files are covered by their own licenses.

## Build on Windows x64

**The bundled toolchain requires 64-bit Windows (x64).** VASM and VLINK are x64 executables. The included WinUAE emulator is also x64 and is only needed to run or debug the demo.

From the repository root, open PowerShell or Command Prompt and run

```powershell
cd Projects\PJZ2
.\MakeBuild.cmd gendemo
```

The script sets up the bundled tools, converts the assets, assembles and links the demo, then packs it with Shrinkler. The result is `dh0\PJZ-PlanetDiscoBalls`. No editor, system-wide Make installation or Kickstart ROM is needed to build. Run `.\MakeBuild.cmd` without arguments for help.

### Build and run

Use these commands from `Projects\PJZ2`.

| Command | Result |
| --- | --- |
| `.\MakeBuild.cmd gendemo run` | Build the packed demo and launch WinUAE using AROS |
| `.\MakeBuild.cmd run` | Run the last build without rebuilding |
| `.\MakeBuild.cmd gendemo DEBUG=1` | Build with symbols and skip packing |
| `.\MakeBuild.cmd genadf` | Build the demo and create `Release\ADF\PJZ-PlanetDiscoBalls.adf` and a ZIP |
| `.\MakeBuild.cmd gendata` | Convert the assets only |
| `.\MakeBuild.cmd clean` | Remove generated objects, executables, converted assets and releases |

All builds share the same executable path. Rebuild the full demo after testing an individual part. To use your own Kickstart 1.3 ROM, place it at `WinUAE\Roms\kick13.rom` under the repository root and run `.\MakeBuild.cmd gendemo run TARGET=runa500`.

### Optional VSCode setup

1. Open `Projects\PJZ2` as a folder or open its `_Intro.code-workspace` file.
2. Press **Ctrl+Shift+B** for **Build and run**. Use **Terminal > Run Task** for release, debug, ADF, assets and clean tasks.
3. For **F5** debugging, install [Amiga Assembly by prb28](https://marketplace.visualstudio.com/items?itemName=prb28.amiga-assembly) with `winuae6` support. Choose **Planet Disco Balls (WinUAE A500, AROS)** if prompted. F5 runs **Build debug** first and requests a stop on entry.

The tasks use the same Makefile as the command line. No global `amiga-assembly.binDir` override or local extension binaries are required. When switching back to a packed build, use **Build release** or **Build and run**.

### Individual parts

Each part has its own folder under `Projects\PJZ2`. For example, `.\MakeBuild.cmd gencredits run` launches just the credits. Choose one part per command.

```powershell
.\MakeBuild.cmd genstretchvert run
.\MakeBuild.cmd genparalines run
.\MakeBuild.cmd genvector run
.\MakeBuild.cmd gengreetz run
.\MakeBuild.cmd genibobs run
.\MakeBuild.cmd genbackdrop1 run
.\MakeBuild.cmd gencredits run
```

### Toolchain notes

The Windows build uses VASM 2.0g and VLINK 0.18b. The emulator is WinUAE 6.1 x64. The VASM and VLINK manuals are in `Manuals`. To use Make directly, open `_DevCmdPrompt.cmd` and run `make gendemo`.

VASM reports warning 87 for `AMIGAKLANG_Temp` and two instances of warning 2058 for branches to the next instruction in the original demo. These warnings are expected with this toolchain. Keep `-opt-movem` disabled because splitting a word-sized MOVEM can change the upper halves of registers used in the credits.

The "Framework" folder is probably the most generic and useful as it contains all the helper functions, libraries, startup code, etc.

Any problems [email me](mailto:jon@autoitscript.com) or contact Antiriad_UK on [English Amiga Board](http://eab.abime.net/index.php).

## Thanks

Thanks to these people for the tools and scripts used in this demo. It wouldn't have been possible without
you!

* Virgill - Amigaklang and convincing me to enter Revision 2021
* Hannibal/Lemon. - KingCon
* Blueberry/Loonies - Shrinkler
* Soundy/The Deadliners - Gradient Master
* Axis/Oxyron - Planet Rocklobster source
* Frank Wille - VASM 68k
* prb28 - [ASM extension for VSCode](https://github.com/prb28/vscode-amiga-assembly)
* Toni Wilen - WinUAE
