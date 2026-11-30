# RellikRig Headless v1.41 Beta

RellikRig runs on the mining server as its normal user. The browser reads authenticated HTTPS statistics and submits control requests. Closing a tab leaves mining, AutoTune, benchmarks and stability monitoring running. Returning to the dashboard reads the same server session.

The controller, GPU engines and AutoTune runner come from the published v1.41 Linux AppImage. The web adapter uses the desktop measurement, profile stability, calculator and receipt validation modules. It does not implement a second tuning search or mining kernel.

The qualification report records tested hardware, installation checks and remaining platform limits. Read `VALIDATION.md` before deployment.

## Install on a clean rig

For a complete SSH copy-and-install walkthrough, see [Ubuntu installation instructions](INSTALL-UBUNTU.md).

Requirements: systemd, x86-64 Linux with glibc 2.38 or newer (Ubuntu 24.04 or newer), a working matching NVIDIA driver and `nvidia-smi`. The installer supports Ubuntu/Debian and Arch/Garuda package managers. Keep the selected LAN IP reserved in the router. Use the computer's actual hostname followed by `.local` so Avahi can resolve it.

The distribution archive includes the verified v1.41 AppImage, GPU helper installer, full headless adapter source, assets, tests and SHA-256 manifests. Stop an existing GUI-controlled miner before installing a second mining service on the same GPUs.

```sh
cd RellikRig-Headless-Linux-1.41-beta-x86_64
sha256sum -c PACKAGE-SHA256SUMS
sudo sh install.sh --user user --bind 192.168.1.*** --hostname rellikserv.local
```

Replace `user` and `192.168.1.***` with your actual Ubuntu username and complete rig IP address before running any commands. Replace the hostname with the rig's hostname. The installer installs runtime libraries, a root-owned GPU helper authorized for that user, a versioned web application and `rellikrig-headless.service`. The miner and web application run as the selected user. Administrator authorization is required once for installation and overclock helper setup; no administrator password is saved.

`--stage` installs the service definition without enabling or starting the headless service. Stop an existing headless service before using it. It is intended for a clean installation or a maintenance window; the outer installer also installs the helper and runtime dependencies. For staging only the web service against an existing runtime, use `service_install.py --stage --user ... --miner ... --bind ... --hostname ...`.

Open `https://rellikserv.local` or `https://192.168.1.***`. The first connection prompts you to create a dashboard password. Configure the wallet, pool and GPUs, save settings, then start mining. Change the dashboard password in Settings / App; a change signs out all browser sessions.

## LAN access and local certificates

The service binds a specific private IPv4 address and accepts clients from that interface's actual subnet. Explicit additional private CIDRs can be configured with `--allow-network`. It does not register Cloudflare records, enroll rigs in a cloud service, open router ports or create an internet tunnel.

The installer generates a unique self-signed certificate and private key on the rig. Import the public certificate once on each client to remove the browser warning. The private key stays on the rig. Publicly trusted per-rig certificates and automatic registration are not part of this edition.

On Linux Chromium, import the public server certificate as a trusted peer (`P,,`) using the NSS database described in [Chromium's certificate documentation](https://chromium.googlesource.com/chromium/src/+/master/docs/linux/cert_management.md). Verify its fingerprint through SSH or directly on the rig before trusting it. Other client systems have their own certificate managers.

For SSH-tunnel access, bind to `127.0.0.1` and forward a client port, for example `ssh -N -L 8443:127.0.0.1:443 user@rellikserv.local`. Trust the server's certificate and open `https://localhost:8443`. The dashboard password still applies.

## Mining and tuning

The dashboard detects GPUs by physical UUID, displays real-time hardware and miner statistics, and supports per-card enable/disable, TLS pool routes, backup pools, Pearl and NOCK pages, observation benchmarks, performance history, CSV/JSON export and profitability scenarios.

AutoTune invokes the packaged runner against the active miner. Tune-all runs cards sequentially and applies the selected Fastest, Balanced or Efficient profile. Search candidates use 10-second screening, winners use 60-second confirmation, and the selected settings are observed for a 30-minute stability check. The readout separates requested trial settings, observed clocks, live readings and trial averages. Completed stability reports enter benchmark history.

Rate, efficiency and temperature indicators use the desktop classifier. Their measured references belong to the server, so disconnecting or refreshing a browser does not reset them. Display settings include temperature units, elevated temperature, hashrate-drop and efficiency-change thresholds. Explicit local GPU/CPU verification failures are delivered through the same engine fault protocol; ordinary pool replies are not treated as local calculation errors.

Only confirmed non-stale rejection or driver-failure evidence can mark clock settings unstable. The blacklist records the exact combination on the physical GPU; a failed card's profile is stopped after helper restoration while other cards retain their profiles. Blocked saved choices are removed from automatic reapplication. Interrupted work and stale jobs are not treated as clock instability. A new mining session checks ownership, helper authorization, capabilities and recovery state before reapplying saved profiles to fresh work. Profile switches and new tuning requests drain and restore the previous helpers before starting another.

The LACT checkboxes request the desktop whole-rig handoff: stop every worker, confirm clock-helper restoration, suspend LACT through the authorized helper, then restart mining before applying settings. Stop, cancellation or shutdown returns control only after workers and helpers drain. Interrupted handoffs require explicit recovery. These paths have automated fixture coverage; physical LACT service qualification remains pending. Unsupported NVIDIA controls remain unavailable. RTX 20-series use of the standalone experimental backend must be selected explicitly and qualified on the intended hardware.

NOCK acceptance uses the desktop's validated per-proof events or an exact join between local submitted proofs and committed HTTPS pool receipts. Pearl acknowledgements and wallet-wide totals do not become session NOCK shares. Missing receipt or rate evidence remains unavailable. Pool wallet sections are labeled separately from local session statistics. NOCK compute and qualified bound-work timing remain distinct in benchmarks.

## Startup, recovery and maintenance

The installed service waits for the configured LAN address and starts on boot. It restores the last explicit Start, Pause or Stop choice when the application preference permits. A fresh install starts stopped. Stop and Pause remain effective across reboots; browser connection state never controls the miner. History recording and display preferences are saved on the server.

An unfinished clock journal blocks automatic mining startup until recovery is confirmed through the installed helper. It is not deleted to force a restart. Stopped workers must actually release their GPU before other workloads use it.

Local SSH administration can control the existing service through its private Unix socket, without changing the dashboard password or launching a second miner:

```sh
rellikrig-cli status
rellikrig-cli stop
rellikrig-cli start
rellikrig-cli pause
rellikrig-cli resume
rellikrig-cli cancel
rellikrig-cli profiles --uuid GPU-YOUR-PHYSICAL-UUID
rellikrig-cli apply --uuid GPU-YOUR-PHYSICAL-UUID --role auto-efficient
rellikrig-cli tune --uuid GPU-YOUR-PHYSICAL-UUID --role auto-performance --resume
# Optional: --all-gpus tunes enabled cards sequentially; --suspend-lact requests the whole-rig handoff.
```

Run these as the rig user. The installed command uses the existing service and shares its control logic with HTTPS. `cancel` requests normal server cleanup and preserves selected profiles; inspect status before starting another scan. For hardware qualification after an uncertain failure, `tune` accepts an explicit `--max-core-offset-mhz` ceiling. This filters higher-offset candidates for that scan without declaring them unstable. The RellikServ GPU 1 recovery run uses a temporary +200 MHz ceiling; this is not full-range qualification. CUDA fatal output is mapped to the physical GPU and delivered even when hashrate disappears, matching the desktop fault path. Private `tune-events-GPU-*.jsonl` files retain trial, fault and restoration evidence.

```sh
systemctl status rellikrig-headless.service
journalctl -u rellikrig-headless.service -n 100
```

The local settings directory defaults to `~/.config/rellikrig-headless`. Back it up before an upgrade. Settings → Save diagnostics ZIP exports process, hardware and tuning status without private configuration files or raw logs.

Update checks are user-initiated. Only compatible headless packages are offered. Downloads are bounded and verified against the release SHA-256 checksum. Stop mining and use the administrator installer to activate an update; the web application does not execute a downloaded archive as root. Local TLS certificates can be reloaded with `systemctl reload rellikrig-headless.service` without restarting mining once this candidate is installed.

## Source verification

```sh
python3 -m unittest discover -s tests -v
node --check static/app.js
sh -n install.sh
```

Tests cover fake-process control, profile handoff, restored intent, recovery refusal, stale-share handling, receipt attribution, password setup/change, HTTPS authentication, LAN access rules, diagnostics and update integrity. They complement the live hardware evidence in `VALIDATION.md`; they do not replace it. The `vendor/` modules are unchanged copies of the matching desktop source, with hashes in `vendor/SHA256SUMS`.
