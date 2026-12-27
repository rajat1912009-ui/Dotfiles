function caelestia-lab
    set -l container caelestia-host-lab
    
    if test (podman inspect --format '{{.State.Running}}' $container) != true
        podman start $container
        or return 1
    end
    
    podman exec -it \
                --user 1000:1000 \
                --env HOME=/home/ciel \
                --env USER=ciel \
                --env XDG_RUNTIME_DIR=/tmp/runtime-ciel \
                $container /usr/bin/bash -c '
            mkdir -p "$HOME/.cache" "$XDG_RUNTIME_DIR"
            chmod 700 "$XDG_RUNTIME_DIR"

            export XDG_CACHE_HOME="$HOME/.cache"
            export WAYLAND_DISPLAY=/run/host-wayland
            export AQ_BACKEND=wayland

            export QML_IMPORT_PATH=/workspace/caelestia/build/qml
            export QML2_IMPORT_PATH=/workspace/caelestia/build/qml

            export LD_LIBRARY_PATH="/workspace/caelestia/build/plugin/src/Caelestia/State:/workspace/caelestia/build/plugin/src/Caelestia/Services:/workspace/caelestia/build/plugin/src/Caelestia/Models:/workspace/caelestia/build/plugin/src/Caelestia/Settings:/workspace/caelestia/build/plugin/src/Caelestia/Components:/workspace/caelestia/build/plugin/src/Caelestia/Config:/workspace/caelestia/build/plugin/src/Caelestia/Shaders:/workspace/caelestia/build/plugin/src/Caelestia/I18n:/workspace/caelestia/build/plugin/src/Caelestia/Blobs:/workspace/caelestia/build/plugin/src/Caelestia/Images:/workspace/caelestia/build/plugin/src/Caelestia/Multimedia:/workspace/caelestia/build/plugin/src/Caelestia:$LD_LIBRARY_PATH"

            exec /usr/bin/bash -i
        '
end
