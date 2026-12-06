#!/bin/bash
XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}
if [ -d "/opt/system/Tools/PortMaster/" ]; then
  controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then
  controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then
  controlfolder="$XDG_DATA_HOME/PortMaster"
else
  controlfolder="/roms/ports/PortMaster"
fi

source $controlfolder/control.txt
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls

GAMEDIR="/$directory/ports/ashorthike"
cd "$GAMEDIR"
> "$GAMEDIR/log.txt" && exec > >(tee "$GAMEDIR/log.txt") 2>&1

if [ ! -f player/.ready ]; then
    bash setup/install || { pm_message "Setup failed. See log.txt in ashorthike."; sleep 6; exit 1; }
fi

export SDL_GAMECONTROLLERCONFIG="$sdl_controllerconfig"
export XDG_RUNTIME_DIR=${XDG_RUNTIME_DIR:-/run}
export UA_PAD_NAME='Xbox Wireless Controller'
export UA_UNITY_ARGS='-job-worker-count 2' UA_FPS=5 UA_MAX_DT=0.05
export UA_AUDIO_RATE=24000
export UA_PREFS_DEFAULTS='TARGET_FPS_=30 PIXWIDTH_=240 FPS_=0 vsync=0 base_level=0 saved_effects=0 shadows_settings=0'
export UA_QUALITY='msaa=0,pixel_lights=1,anisotropic=1,soft_particles=0'
[ "${DEVICE_CPU:-}" != h700 ] || export UA_SOC_MODEL=H700 UA_SOC_MANUFACTURER=Allwinner
[ ! -f port.env ] || source port.env
binary=ashorthike.aarch64
chmod +x "$GAMEDIR/$binary"
pm_platform_helper "$GAMEDIR/$binary"
$GPTOKEYB2 "$binary" &
"$GAMEDIR/$binary" "$GAMEDIR/player"
pm_finish
