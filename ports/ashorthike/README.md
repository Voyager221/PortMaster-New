## Notes

Thanks to adamgryu for creating A Short Hike!

## Installation

1. Extract the ZIP into your ports directory using PortMaster or place the launcher and its folder as you would other muOS ports.
2. Copy AShortHike_Data from Steam Linux depot 1055543 (Unity 2021.3.45f2) into ashorthike/gamedata/.
3. Launch A Short Hike and allow several minutes for the first setup. If it fails, see ashorthike/log.txt.

The archive contains the launcher, setup helpers, donor Unity 2021.3.45f2 ARM64 runtime package, and ARM64 host components. You only supply the Steam game files. No existing PC save is required or imported.

## Controls

The port uses the standard muOS controller mapping with Xbox glyphs. Use the bottom face button to confirm and Start + Select to exit.

## Performance

The initial settings are threaded rendering, a 240-pixel render width and a 30 fps target. To override the launch settings, create an optional ashorthike/port.env with shell exports. The game may label the custom width as ??? (240).

The installed port has been exercised on the RG35XX H running muOS. See the licenses directory for runtime components.

## Compile

The ARM64 host, converter, and Mono bridge are built from [portmaster-unity](https://github.com/wild1walker/portmaster-unity). The package includes those binaries. The included setup script converts the supplied files on the handheld on first launch. The `licenses/Mono-source.txt` file identifies the Mono and dependency revisions used for the included runtime.
