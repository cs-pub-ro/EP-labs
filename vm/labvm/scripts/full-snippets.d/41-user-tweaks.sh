#!/bin/bash
[[ -n "$__INSIDE_VM_RUNNER" ]] || { echo "Only call within VM runner!" >&2; return 1; }
# VM install initialization

# this will be ran as the `student` / `root` users
function _install_home_config() {
	set -e
	# install labvm-dotfiles:
	COMPONENTS=()
	if [[ "$USER" == "root" ]]; then COMPONENTS+=(-nvim); fi
	"$EP_SRC/files/labvm-dotfiles/install.sh" "${COMPONENTS[@]}"
}

_exported_script="$(declare -p EP_SRC); $(declare -f _install_home_config)"
for usr in student root; do
	chsh -s /usr/bin/zsh "$usr"
	echo "$_exported_script; _install_home_config" | su -c bash "$usr"
done

