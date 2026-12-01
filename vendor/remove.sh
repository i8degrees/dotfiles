#!/bin/sh
#
# unbootstrap vendor git submodules
#
# shellcheck shell=dash
#

# TODO(JEFF): Add path checking to this script
VENDOR_HPP="vendor/human-plus-plus.git"

git submodule sync || exit 254
git submodule deinit -f "${VENDOR_HPP}" || exit 255

rmdir -v "${VENDOR_HPP}"

