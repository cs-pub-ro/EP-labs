# Sample VM build script config
# also check out framework/config.default.mk for all variables.

# Lab VM edition
EP_LABVM_VERSION = 2026

# Base .iso images dir
BASE_ISO_DIR ?= $(HOME)/Downloads/iso

# E.g., move build output (VM destination) directory to an external drive
#BUILD_DIR ?= /media/myssd/tmp/packer

# Preload VM with SSH keys (must be absolute)
#VM_AUTHORIZED_KEYS = $(abspath dist/authorized_keys)

# Password for cloud VM's console
#EP_CLOUD_ADMIN_PASSWORD=iscrullz  # change this

