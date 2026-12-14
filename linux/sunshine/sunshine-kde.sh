#!/usr/bin/env bash
# Switch KDE outputs for Sunshine streaming.
set -euo pipefail

VIRTUAL_OUTPUT="${SUNSHINE_KDE_OUTPUT:-DP-3}"
WIDTH="${SUNSHINE_CLIENT_WIDTH:-3840}"
HEIGHT="${SUNSHINE_CLIENT_HEIGHT:-2160}"
FPS="${SUNSHINE_CLIENT_FPS:-60}"
PHYSICAL_OUTPUTS=(DP-1 DP-2)

case "${1:-}" in
    connect)
        if ! mode=$(kscreen-doctor -j | jq -er \
            --arg output "$VIRTUAL_OUTPUT" --arg width "$WIDTH" \
            --arg height "$HEIGHT" --arg fps "$FPS" '
            def closest($width; $height; $fps):
                map(select(.size.width == $width and .size.height == $height))
                | min_by((.refreshRate - $fps) | fabs);
            .outputs[] | select(.name == $output and .connected) | .modes
            | closest(($width | tonumber); ($height | tonumber); ($fps | tonumber))
              // (map(select((.refreshRate | round) == 60)) | closest(2560; 1440; 60))
            | .id'); then
            printf 'No requested resolution or 1440p/60 mode available on %s; leaving displays unchanged.\n' "$VIRTUAL_OUTPUT" >&2
            exit 1
        fi
        changes=("output.${VIRTUAL_OUTPUT}.enable" "output.${VIRTUAL_OUTPUT}.mode.${mode}")
        for output in "${PHYSICAL_OUTPUTS[@]}"; do
            changes+=("output.${output}.disable")
        done
        kscreen-doctor "${changes[@]}"
        ;;
    disconnect)
        changes=()
        for output in "${PHYSICAL_OUTPUTS[@]}"; do
            changes+=("output.${output}.enable")
        done
        kscreen-doctor "${changes[@]}" "output.${VIRTUAL_OUTPUT}.disable"
        ;;
    *)
        printf 'Usage: %s {connect|disconnect}\n' "${0##*/}" >&2
        exit 2
        ;;
esac
