#!/bin/sh
set -e
TOP="$(CDPATH= cd -- "$(dirname "$0")" && pwd)"
cd "$TOP"

if [ -z "$CC" ]; then
	if command -v i386-win32-tcc >/dev/null 2>&1; then
		CC=i386-win32-tcc
	else
		CC=tcc
	fi
fi
export CC
export HOSTCC="${HOSTCC:-tcc}"
export CROSS_COMPILE="${CROSS_COMPILE:-}"
export STRIP="${STRIP:-:}"

exec ./build.sh "$@"
