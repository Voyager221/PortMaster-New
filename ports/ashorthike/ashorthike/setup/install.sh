#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
root=$PWD
data="${1:-$root/gamedata/AShortHike_Data}"
work="$root/setup/work"
player="${2:-$root/donor/unity-2021.3.45f2-android-player-arm64}"
donor_apk="$root/donor/donor-2021.3.45f2-il2cpp-arm64.apk"

if [[ ! -f "$data/Managed/Assembly-CSharp.dll" ]]; then
    echo "Missing Steam data (gamedata/AShortHike_Data/Managed/Assembly-CSharp.dll). See README.md."
    exit 1
fi

mkdir -p "$work/patches" "$work/input"
if [[ ! -f "$player/player.json" ]]; then
    if [[ ! -f "$donor_apk" ]]; then
        echo "Missing Unity 2021.3.45f2 Android player files or donor APK. See README.md."
        exit 1
    fi
    player="$work/donor-player"
    setup/pmu player donor 2021.3.45f2 "$player" --backend il2cpp --abi arm64-v8a --managed --apk "$donor_apk"
fi

playerlibs="$player/Variations/il2cpp/Release/Libs/arm64-v8a"
if [[ ! -f "$player/player.json" ||
      ! -f "$playerlibs/libunity.so" || ! -f "$playerlibs/libmain.so" ||
      ! -f "$player/Variations/il2cpp/Managed/UnityEngine.CoreModule.dll" ]]; then
    echo "Incomplete Unity 2021.3.45f2 Android player files. See README.md."
    exit 1
fi

python3 setup/prefer_gamepad.py "$data/Managed/Assembly-CSharp.dll" "$work/patches/Assembly-CSharp.dll"
python3 setup/use_linux_audio_catalog.py "$data/Managed/Unity.Addressables.dll" "$work/patches/Unity.Addressables.dll"
setup/asmpatch --only=inputsystem-android --no-optimize "$data/Managed" "$work/input"

if [[ ! -f "$work/.prepared" ]]; then
    cp -a "$data/." "$work/game"
    touch "$work/.prepared"
fi
setup/pmu convert "$work/game" --config setup/convert.json
setup/pmu android-data --src "$work/game" --pkg "$player" --out "$work/android" \
    --zip-dir "$work/player" --name AShortHike --package com.pmunity.ashorthike \
    --mono64 --mono-etc "$data/MonoBleedingEdge/etc/mono" --pack all \
    --managed-file "$work/patches/Assembly-CSharp.dll" \
    --managed-file "$work/patches/Unity.Addressables.dll" \
    --managed-file "$work/input/Unity.InputSystem.dll"
mkdir -p "$work/player/lib"
cp "$playerlibs/libmain.so" "$playerlibs/libunity.so" lib/*.so "$work/player/lib/"
mv "$work/player" "$root/player"
touch "$root/player/.ready"
rm -rf "$work"
