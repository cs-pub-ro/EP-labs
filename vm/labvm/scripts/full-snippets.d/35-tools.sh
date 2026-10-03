#!/bin/bash
[[ -n "$__INSIDE_VM_RUNNER" ]] || { echo "Only call within VM runner!" >&2; return 1; }
# Install linux / security / pentest tools

# install fetch.sh script
FETCH_SCRIPT_URL="https://raw.githubusercontent.com/niflostancu/release-fetch-script/master/fetch.sh"
sudo wget -O /usr/local/bin/fetch.sh "$FETCH_SCRIPT_URL"
chmod +x /usr/local/bin/fetch.sh

# terminal utilities: (mostly also covered in fully_featured)
pkg_install --no-install-recommends tmux vim-nox nano bash-completion less \
	pciutils usbutils lshw sysstat

# security utils
pkg_install --no-install-recommends ltrace exiftool binwalk sqlmap nikto john \
	netcat-openbsd testdisk foremost xxd

# python / dev libraries
pkg_install --no-install-recommends \
	python3 python3-venv python3-pip python3-setuptools libssl-dev libffi-dev

# Github packages' architecture
GH_ARCH=x86_64

# add qemu-user + C libraries for aarch64
if uname -m | grep aarch64 >/dev/null; then
	GH_ARCH=arm64
	pkg_install --no-install-recommends qemu-user qemu-user-binfmt
	# install cross compiler (+ gdb in recommends)
	pkg_install gcc-x86-64-linux-gnu gcc-i686-linux-gnu
	dpkg --add-architecture i386
	dpkg --add-architecture amd64
	# to run x86 executables, we also need some userspace libraries...
	apt-get update
	apt-get install -y libc6:i386 libc6:amd64 libc6-dbg:i386 libgcc-s1:i386
fi

# Install a newer neovim (from github releases)
NEOVIM_DEST="/opt/nvim"
NEOVIM_URL="https://github.com/neovim/neovim/releases/download/{VERSION}/nvim-linux-$GH_ARCH.tar.gz"
NEOVIM_ARCHIVE=/tmp/nvim-linux.tar.gz
fetch.sh --download=/tmp/nvim-linux.tar.gz "$NEOVIM_URL"
rm -rf "$NEOVIM_DEST" && mkdir -p "$NEOVIM_DEST"
tar xf /tmp/nvim-linux.tar.gz --strip-components=1 -C "$NEOVIM_DEST"
ln -sf "$NEOVIM_DEST/bin/nvim" "/usr/local/bin/nvim"

# unfortunately, most nvim plugins require nodejs + npm :| 
pkg_install --no-install-recommends nodejs npm

