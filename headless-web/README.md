# RellikRig Headless v1.41 Beta RC3

Run RellikRig on an Ubuntu server and control it through a password-protected LAN web dashboard. Mining, AutoTune, profile monitoring and benchmarks run on the server and continue when the browser closes. No desktop or VNC is required.

The archive includes the mining runtime and SM75 resources, compiled one-time administrator installer, compiled web backend, embedded desktop assets, CLI and SHA-256 manifests. The shared v1.41 AutoTune search uses 10-second screening, 60-second winner verification and a recorded 30-minute stability observation. Fastest, Balanced and Efficient profiles are selected per physical card; tune-all runs cards sequentially.

## Install over SSH

See [the complete Ubuntu walkthrough](INSTALL-UBUNTU.md) for driver preparation, copying the archive from your PC, checksum verification and first-password setup. The examples use `user` and `192.168.1.***`; substitute your real username and full LAN address.

```sh
sha256sum -c SHA256SUMS-HEADLESS-rc3.txt
tar -xzf RellikRig-Headless-Linux-1.41-beta-rc3-x86_64.tar.gz
cd RellikRig-Headless-Linux-1.41-beta-x86_64
sha256sum -c PACKAGE-SHA256SUMS
sudo ./RellikRig-Headless install --user user --bind 192.168.1.*** --hostname "$(hostname -s).local"
```

Open `https://192.168.1.***` or `https://HOSTNAME.local`. The first connection asks you to create a dashboard password. Enter your own wallets, pool routes and GPU selections in Settings, save, and start mining. Change the password in Settings / App. The normal rig account runs the dashboard and miner. Administrator authorization is required once to install the root-owned overclock helper; the sudo password is not stored.

Requirements: x86-64 Ubuntu 24.04 or newer, systemd, glibc 2.38 or newer, working NVIDIA driver and `nvidia-smi`. No separate CUDA toolkit is required. Arch/Garuda installation is also supported by the package manager path; the clean RC3 installer fixture targets Ubuntu.

## RC3 changes

- Corrected managed SM75 rates reused across clock trials. Each tuning measurement now comes from advancing, session/UUID-bound audited work counters; cached or stale measurements cannot be reused.
- Restored GPU clocks through the existing helper before LACT recovery. Thermal recovery waits for verified idle workers/contexts and 30 continuously cool seconds before restarting, while respecting Stop, Pause, settings changes and GPU-priority holds.
- Added accurate purple NOCK jobs, measured shared GPU work, source interruptions and pool-confirmed shares interleaved with cyan Pearl terminal lines. Native telemetry and ordinary console streams have independent readers. A Pearl acknowledgment is not counted as a NOCK receipt without exact pool reconciliation.
- Included optional `--fan-safety`: supported NVIDIA fans run at 100% from 70 °C and return to driver automation at 68 °C. The dedicated root-owned process has no mining or clock authority.
- Set fresh dashboard critical temperature and fresh experimental SM75 machine ceiling to 85 °C. Existing limits remain unchanged; AutoTune keeps its separate lower trial ceiling.
- Added RC-aware headless update selection and matching checksum lookup within an existing engine release. Updates remain user initiated; the website never installs a downloaded archive as root.
- Hardened upgrades to refuse replacement until mining and helpers are stopped. Existing credentials, certificates, wallet settings, saved profiles and history remain in the account's configuration directory.

## Features and controls

The web pages retain the desktop assets and layout: dashboard and GPU statistics, Pearl and NOCK session pages, pool-recorded wallet data, benchmark history/details/charts, JSON/CSV export, profitability calculator, diagnostics and grouped settings. Displayed requested controls are separate from observed hardware clocks. Missing or unverified data stays unavailable.

```sh
rellikrig-cli status
rellikrig-cli stop
rellikrig-cli start
rellikrig-cli pause
rellikrig-cli resume
rellikrig-cli cancel
rellikrig-cli profiles --uuid GPU-YOUR-PHYSICAL-UUID
rellikrig-cli tune --uuid GPU-YOUR-PHYSICAL-UUID --role auto-performance --all-gpus --suspend-lact
```

Use `--resume` to continue saved tuning. A temporary `--max-core-offset-mhz` ceiling can restrict a single-card qualification run without permanently blacklisting settings. Only confirmed clock-failure evidence marks an exact combination unstable; source interruptions and stale work are separate.

## LAN and certificates

HTTPS defaults to port 443 on the selected private address and restricts access to that interface's LAN subnet. Each rig generates its own self-signed certificate. Trust its public certificate separately on each client after checking the fingerprint over SSH. The private key remains on the rig. No Cloudflare enrollment, public DNS registration, router forwarding or public tunnel is configured.

## Qualification and limits

Hardware profiles and benchmark results apply to the physical card and measured settings recorded in each result.

`--gpu-idle-only` starts held and requires a separately qualified root priority broker. RC3 includes the adapter and selection-bound local API; it does not install a pool-specific proof owner or treat 0% utilization alone as safe admission. FP8/fork readiness is separate from this headless release.

## Check the installed service

```sh
rellikrig-cli status
systemctl status rellikrig-headless.service --no-pager
journalctl -u rellikrig-headless.service -n 100 --no-pager
```

The proprietary backend, AutoTune implementation and mining engine are supplied as compiled binaries. Third-party license notices are retained. Browser assets are delivered to the browser for rendering.

[Release notes](RELEASE-NOTES.md) · [Ubuntu instructions](INSTALL-UBUNTU.md)
