# VD Shaders

Brighter, clearer maps for the Roblox game Violence District. It draws the effects in a window over the game and doesn't change the game itself.

## [Download for Windows](https://github.com/asnreal/VD-Shaders/releases/latest/download/VD-Shaders-Setup.exe)

2 MB. Every version is on the [releases page](https://github.com/asnreal/VD-Shaders/releases).

1. Run Setup. Windows may warn you because it isn't code-signed: click **More info**, then **Run anyway**.
2. Start VD Shaders, then the game.
3. Press **Home** in the game for the menu. **Ctrl+PageUp** and **Ctrl+PageDown** switch presets.

It has presets for Bay Harbor, Asylum, Ashwood Farm and Village, and one for every other map. Some tournaments don't allow visual filters, so check the rules first.

For map callouts, see [ImageOverlay](https://github.com/asnreal/ImageOverlay).

## Building

`build.ps1` builds the app and Setup. It needs Visual Studio 2022 Build Tools with C++, and CMake.

## Credits

This is a small, modified version of [Unishade](https://github.com/OMouta/Unishade) by OMouta, under the [MIT license](LICENSE). It isn't made or supported by the Unishade project. The effects are by their own authors, listed in [package/licenses](package/licenses/README.txt).
