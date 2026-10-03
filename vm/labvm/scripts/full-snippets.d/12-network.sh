#!/bin/bash
[[ -n "$__INSIDE_VM_RUNNER" ]] || { echo "Only call within VM runner!" >&2; return 1; }
# VM network configuration

# Change hostname to ep-vm
if [[ "$(hostname)" != "ep-vm" ]]; then
	hostnamectl set-hostname ep-vm
	sed -i "s/^127.0.1.1\s.*/127.0.1.1       ep-vm/g"  /etc/hosts
fi

