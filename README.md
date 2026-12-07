> [!IMPORTANT]
> **IF YOU WANT THE FULL MAINTAINED EXPERIENCE OF VD SHADERS, GO TO [VD SUITE](https://github.com/asnreal/VD-Suite)**

<p align="center">
  <img src="assets/Unishade.png" width="104" alt="VD Shaders' icon"/>
</p>

<h1 align="center">VD Shaders</h1>

<p align="center">
  Brighter, clearer maps for the Roblox game <b>Violence District</b>.
</p>

<p align="center">
  <a href="https://github.com/asnreal/VD-Shaders/releases/latest"><img src="https://img.shields.io/github/v/release/asnreal/VD-Shaders?label=version&color=a8121f" alt="Latest version"/></a>
  <a href="https://github.com/asnreal/VD-Shaders/releases"><img src="https://img.shields.io/github/downloads/asnreal/VD-Shaders/total?color=a8121f" alt="Downloads"/></a>
  <img src="https://img.shields.io/badge/platform-Windows-a8121f" alt="Windows"/>
</p>

<p align="center">
  <a href="https://github.com/asnreal/VD-Shaders/releases/latest/download/VD-Shaders-Setup.exe"><img src="https://img.shields.io/badge/Download_for_Windows-a8121f?style=for-the-badge&logo=windows&logoColor=white" alt="Download for Windows" height="44"/></a>
  <br/><sub><a href="https://github.com/asnreal/VD-Shaders/releases">All versions</a></sub>
</p>

It draws the effects in a window over the game and doesn't change the game itself.

## Before and after

<table>
  <tr>
    <td><img src="https://raw.githubusercontent.com/asnreal/VD-Suite/main/docs/effects-off.jpg" alt="The Bay Harbor without effects"/></td>
    <td><img src="https://raw.githubusercontent.com/asnreal/VD-Suite/main/docs/effects-on.jpg" alt="The Bay Harbor with effects"/></td>
  </tr>
  <tr>
    <td align="center">Effects off</td>
    <td align="center">Effects on</td>
  </tr>
</table>

## What's in it

| | |
|---|---|
| 🎨 **Presets** | One for each of Bay Harbor, Asylum, Ashwood Farm and Village, and one for every other map. |
| 🌫️ **Effects** | DeHaze, LiftGammaGain, Local Contrast, Vibrance, Colourfulness, sharpening, Deband, SMAA and Selective Color. |
| 🪶 **Light** | Only the effects it uses, with no add-ons, downloads or Discord status. |

## How to install

1. Click **[Download for Windows](https://github.com/asnreal/VD-Shaders/releases/latest/download/VD-Shaders-Setup.exe)** and open `VD-Shaders-Setup.exe`.
2. If Windows warns you, click **More info**, then **Run anyway**. Setup isn't code-signed.
3. Click **Install**, then **Open**.

To remove it, open Windows' **Settings > Apps > Installed apps** and uninstall **VD Shaders**.

## How to use

1. Start VD Shaders, then the game in windowed or borderless mode.
2. Press **Home** in the game for the menu.
3. Pick your map's preset with the arrows in the menu, or with **Ctrl+PageUp** and **Ctrl+PageDown**.

Tournaments can have rules of their own, so check them before you compete.

## The other apps

| App | What it is |
|---|---|
| [VD Suite](https://github.com/asnreal/VD-Suite) | VD Shaders, callouts that switch to the map by themselves and the 1v1 timer, in one app |
| [ImageOverlay](https://github.com/asnreal/ImageOverlay) | Just the callouts |
| [VD 1v1 Timer](https://github.com/asnreal/VD-1v1-Timer) | Just the timer |

## Credits

Made by **asnreal**.

This is a small, modified version of [Unishade](https://github.com/OMouta/Unishade) by OMouta, under the [MIT license](LICENSE-Unishade.txt), which still applies to those parts. It isn't made or supported by the Unishade project. The effects are by their own authors, listed in [package/licenses](package/licenses/README.txt).

## Building

`build.ps1` builds the app and Setup. It needs Visual Studio 2022 Build Tools with C++, and CMake.

## License

VD Shaders is free to use, but you may not republish or redistribute it. Share the link to this page instead. See [LICENSE](LICENSE) for the details. Unishade's parts and the effects keep their own licenses.
