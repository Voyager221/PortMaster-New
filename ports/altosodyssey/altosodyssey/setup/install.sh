#!/bin/bash
set -euo pipefail

shopt -s nullglob nocaseglob
staging=$(mktemp -d .install.XXXXXX)
trap 'rm -rf -- "$staging"' EXIT

bundles=(gamedata/*.apks gamedata/*.xapk)
if (( ${#bundles[@]} == 1 )) && [[ ! -f gamedata/base.apk ]]; then
    unzip -q -o -- "${bundles[0]}" base.apk split_config.arm64_v8a.apk -d "$staging"
    base_apk="$staging/base.apk"
    split_apk="$staging/split_config.arm64_v8a.apk"
elif [[ -f gamedata/base.apk && -f gamedata/split_config.arm64_v8a.apk ]]; then
    base_apk="gamedata/base.apk"
    split_apk="gamedata/split_config.arm64_v8a.apk"
else
    printf '%s\n' 'Place base.apk + split_config.arm64_v8a.apk (or one .apks/.xapk bundle) in gamedata/.' >&2
    exit 1
fi

sha_base=$(sha256sum -- "$base_apk"); sha_base=${sha_base%% *}
sha_split=$(sha256sum -- "$split_apk"); sha_split=${sha_split%% *}
if [[ $sha_base != a406ce01180d4cbd658fd0f2d4c431545555032f34bdf1bf359904234e408aa9 ||
      $sha_split != 7785aab31fe06a53490b4feba2b32b33aedd26a4c7f015c2fdfe77706bfb2841 ]]; then
    printf '%s\n' 'Unrecognized APK files. Expected Alto'\''s Odyssey 1.0.45 (110) arm64.' >&2
    exit 1
fi

setup/pmu apk "$base_apk" "$split_apk" "$staging/player" --target arm64
test -s "$staging/player/base.apk"
test -s "$staging/player/android_package.json"
test -s "$staging/player/lib/libunity.so"
touch "$staging/player/.ready"
mv -T -- "$staging/player" player
