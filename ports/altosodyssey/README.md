## Notes

Experimental bring-your-own-copy port of Alto's Odyssey using [PortMaster Unity](https://github.com/wild1walker/portmaster-unity).

Supply your own legally obtained Google Play copy (`base.apk` and `split_config.arm64_v8a.apk`, or the `.apks` bundle, tested with 1.0.45 / version code 110) in `altosodyssey/gamedata/`.

Tested on Anbernic RG35XX H (muOS 2606.0 Andromeda, 640x480) with working Wwise audio via the `libaaudio.so` SDL2 shim and `UA_MAX_DT=0.05`.

## Controls

| Button | Action |
| --- | --- |
| D-Pad / Left Stick | Move touch cursor |
| A | Tap / Hold (jump / backflip) |
| Select + Start | Quit |

## Compile

Built from [PortMaster Unity](https://github.com/wild1walker/portmaster-unity) commit `2c02e5b16d94983d487a4ebecb9241661e8ec7c2` with `patches/alto-runtime.patch` applied (`GLIBC_2.30` target).
