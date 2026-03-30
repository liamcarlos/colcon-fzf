#!/bin/bash

function fuzzybuildtool() {
    local use_symlink=false

    # Check for fuzz dependency
    if ! command -v fzf &> /dev/null; then
        echo " Error: fzf is not installed."
        return 1
    fi

    if [[ "$1" == "-s" ]]; then
        use_symlink=true
    fi

    # 1. Use -m (multi) to allow selecting with TAB
    local pkgs=$(colcon list -n 2>/dev/null | fzf -m --header="TAB to select multiple, ENTER to build" --height=40% --reverse)
    
    if [ -n "$pkgs" ]; then
        # Convert newlines to spaces
        local pkg_list=$(echo "$pkgs" | xargs)

        if [ "$use_symlink" = true ]; then
            echo "Running symlink build ⛓️  "
            colcon build --symlink-install --packages-select $pkg_list
        else
            echo "Running plain build 🛠️  "
            colcon build --packages-select $pkg_list
        fi
    else
        echo "No packages selected."
    fi
}

if ! command -v fbt &> /dev/null; then
    alias fbt='fuzzybuildtool'
fi

