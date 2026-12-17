# shellcheck shell=bash
# Shared project list for tmux-sessionizer and sharingan (sourced, not executed).

PROJECTS_ROOT="$HOME/personal"
PROJECTS_NESTED=("playground") # folders whose sub-folders are also listed as projects

# Print one project directory per line.
list_projects() {
    local nested=() n
    for n in "${PROJECTS_NESTED[@]}"; do
        [[ -d "$PROJECTS_ROOT/$n" ]] && nested+=("$PROJECTS_ROOT/$n")
    done
    find "$PROJECTS_ROOT" "${nested[@]}" -mindepth 1 -maxdepth 1 -type d -not -name '.*' -not -name 'archive'
}
