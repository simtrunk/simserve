#!/bin/sh
# install-simserve.sh INVITE: installs simserve (the SIM bank) from the latest release,
# enrols it at the gateway the invite names, and runs it as a system service (stage 11,
# ADR 0061). The invite is the token the dashboard's "Add bank" gives (st1_…).
#
#   curl -fsSL https://raw.githubusercontent.com/simtrunk/simserve/main/install.sh | sh -s -- st1_…
#
# Published as install.sh in the public simtrunk/simserve repository, whose releases hold the
# SIM bank's archives.
#
# SIMSERVE_VERSION picks a release (default: the latest); SIMSERVE_BIN where simserve goes
# (default /usr/local/bin). Run it as root, or as a user who may sudo.
set -eu

invite=${1:-}
case "$invite" in
st1_*) ;;
*)
	echo "usage: install-simserve.sh INVITE (the st1_… token from the dashboard)" >&2
	exit 2
	;;
esac

repo=https://github.com/simtrunk/simserve
bin=${SIMSERVE_BIN:-/usr/local/bin}
version=${SIMSERVE_VERSION:-latest}

os=$(uname -s | tr '[:upper:]' '[:lower:]')
case "$(uname -m)" in
x86_64 | amd64) arch=amd64 ;;
aarch64 | arm64) arch=arm64 ;;
armv7*) arch=arm-7 ;;
armv6*) arch=arm-6 ;;
i386 | i686) arch=386 ;;
riscv64) arch=riscv64 ;;
*)
	echo "install-simserve: no build for $(uname -m)" >&2
	exit 1
	;;
esac
platform=$os-$arch
# simtrunk/simserve's releases hold simserve-<platform> (simserve and simdoctor) for every
# platform, macOS per architecture (make release-simserve).
archive=simserve-$platform.tar.gz
if [ "$version" = latest ]; then
	url=$repo/releases/latest/download/$archive
else
	url=$repo/releases/download/$version/$archive
fi

sudo=
if [ "$(id -u)" -ne 0 ]; then
	sudo=sudo
fi

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
echo "Downloading $url"
curl -fsSL "$url" -o "$work/$archive"
tar -xzf "$work/$archive" -C "$work"
$sudo install -m 0755 "$work/simserve" "$bin/simserve"
$sudo install -m 0755 "$work/simdoctor" "$bin/simdoctor"
echo "Installed $bin/simserve and $bin/simdoctor"

# Enrolment and the service are the root's: the service runs as root and keeps its
# state in /var/lib/simserve.
$sudo "$bin/simserve" enroll "$invite"
$sudo "$bin/simserve" service install
$sudo "$bin/simserve" service start
echo "simserve runs as a service; its SIMs show on the gateway's SIM banks page."
