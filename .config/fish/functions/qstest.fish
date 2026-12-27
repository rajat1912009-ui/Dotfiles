function qstest
    set -l workspace "$HOME/felt/tests/workspaces/default/caelestia"
    
    cd "$workspace"; or return
    
    set -lx QML2_IMPORT_PATH "$workspace/build/qml:$QML2_IMPORT_PATH"
    
    qs -n -p "$workspace/shell.qml"
end
