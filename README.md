# simserve

simserve turns a computer into a **SIM bank** for [simtrunk](https://simtrunk.com): it links to your
organization and serves the SIM cards in its card readers and USB modems, which simtrunk turns into
SIP lines with calls, SMS and USSD. **simdoctor** checks what those readers, modems and SIMs can do
(SMS, USSD, GSM calls, VoLTE, VoWiFi) before you rely on them.

## Install

The dashboard (**SIM banks → Connect bank**) gives you a one-line install for Linux, macOS and
Raspberry Pi. It downloads simserve and simdoctor, enrols the bank with your one-time token and runs
it as a service:

```sh
curl -fsSL https://raw.githubusercontent.com/simtrunk/simserve/main/install.sh | sh -s -- st1_…
```

Or download your platform's archive from the [latest release](https://github.com/simtrunk/simserve/releases/latest):

| Your computer | Archive |
|---|---|
| Linux, 64-bit Intel or AMD | `simserve-linux-amd64.tar.gz` |
| Linux on ARM 64-bit, Raspberry Pi 3/4/5 (64-bit OS) | `simserve-linux-arm64.tar.gz` |
| Raspberry Pi with a 32-bit OS | `simserve-linux-arm-7.tar.gz` |
| Raspberry Pi Zero and Pi 1 | `simserve-linux-arm-6.tar.gz` |
| Mac with Apple silicon | `simserve-darwin-arm64.tar.gz` |
| Mac with Intel | `simserve-darwin-amd64.tar.gz` |
| Windows | `simserve-windows-amd64.zip`, `simserve-windows-arm64.zip` |
| Linux 32-bit or RISC-V, FreeBSD, NetBSD, OpenBSD | `simserve-<system>-<arch>.tar.gz` |

Each archive holds `simserve`, `simdoctor` and their guide. `SHASUM256.txt` lists the checksum of
every archive and every file in it:

```sh
shasum -a 256 -c SHASUM256.txt --ignore-missing
```

## Use

```sh
sudo simdoctor                 # what your readers, modems and SIMs can do (reads only)
sudo simserve enroll st1_…     # enrol with the token from the dashboard
sudo simserve service install  # run as a service that starts at boot
sudo simserve service start
```

Guides: [download](https://simtrunk.com/docs/sim-bank-software/download),
[using simserve](https://simtrunk.com/docs/sim-bank-software/simserve),
[simdoctor](https://simtrunk.com/docs/sim-bank-software/simdoctor),
[connect a SIM bank](https://simtrunk.com/docs/getting-started/connect-a-sim-bank).

This repository holds the releases and the install script; they are built from simtrunk's
source, which each program names with `simserve version`.
