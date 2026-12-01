#!/bin/sh
#
# bootstrap vendor git submodules
#
# shellcheck shell=dash
#

VENDOR_HPP="vendor/human-plus-plus.git"

git submodule sync || exit 254
git submodule update --init || exit 255

# TODO(JEFF): Add path resolving to this script; this will fail if ran from
# the vendor dir...
if [ -d "${VENDOR_HPP}" ]; then
  cd "${VENDOR_HPP}"
  git pull || exit 253
  make || exit 252
fi

