# RellikRig

**Mining for everyday PCs and multi-GPU rigs, with desktop controls and a web dashboard.** Choose which cards mine, see how each one is doing, and use idle-aware mining to make room for gaming and normal PC use.

**v1.51 for Windows and Linux** adds NEB GPU + CPU and QTC (Quantus) mining alongside Pearl + NOCK merge mining. It includes the new web GUI, per-GPU AutoTune and pools, a startup fix, and headless installation over SSH. The earlier Apple Silicon preview remains available.

Multi-GPU support • Live Auto Tune • Per-card pools and stats • Idle-aware mining • System tray controls  
**0% developer fee** when mining on the official Rellik Pool

[Download v1.51](https://github.com/RellikRig/RellikRig-Pearl/releases/tag/v1.51) · [Install commands](#download-and-quick-start) · [Earlier v1.41 release](https://github.com/RellikRig/RellikRig-Pearl/releases/tag/v1.41) · [Changelog](CHANGELOG.md) · [Pool Dashboard](https://pearl.rellik.dev)

---

### Follow for Updates

- **X / Twitter:** [@rellikdev](https://x.com/rellikdev)
- **TikTok:** [@rellik.dev](https://www.tiktok.com/@rellik.dev)
- **Reddit:** [u/RellikDev](https://www.reddit.com/u/RellikDev)
- **Email Support:** [rellikdev@gmail.com](mailto:rellikdev@gmail.com)

---

### See RellikRig in action

![RellikRig dashboard showing Pearl and NOCK session stats for an RTX 5080 and two RTX 3070 GPUs](docs/media/Multipooldashboard.jpg)

![RellikRig per-GPU pool settings](docs/media/Multipool.jpg)

![RellikRig GPU tuning settings with saved Fastest, Balanced, and Efficient profiles](docs/media/Autotune5080.jpg)

---

### Features and benchmarks introduced in the v1.4 beta

#### Multi-GPU Support — your cards, your choice

**Run supported GPUs together, or leave one free for gaming.** RellikRig detects your cards, remembers which ones you enable, and gives each GPU its own mining controls and statistics.

- **Different pools for different GPUs:** Send supported cards to different Pearl pools at the same time, or use one pool for the whole rig.
- **Pool choices stay with the card:** Your assignments follow the GPU even if the system lists your cards in a different order.
- **Clearer GPU cards:** Check each card’s speed, accepted shares, temperature, power, and efficiency. Expand a card for clocks, fan speed, load, and memory use.

Split your rig between compatible Pearl pools to suit how you want to mine. NOCK availability still depends on the selected pool and the work it provides.

#### Live Auto Tune — find a profile for each GPU

Try supported graphics and memory clock settings **while the selected GPU is mining**, then compare three profiles:

| Profile | What it aims for |
|---|---|
| **Fastest** | The highest measured mining speed among the tested settings. |
| **Balanced** | A balance between mining speed and power use. |
| **Efficient** | The best measured work per unit of energy among the tested settings. |

Auto Tune uses the settings available for each card, screens candidates with 10-second readings, and verifies finalists with 60-second readings. The selected profile is monitored during a saved 30-minute stability benchmark. Profiles belong to the GPU they were tested on. The tuner supports GeForce RTX 20, 30, 40, and 50 series subject to card and driver controls; physical Windows qualification of the RTX 3070 and RTX 2070 remains pending. You can tune eligible GPUs one at a time in a queue and choose which profile to apply afterward.

**Changing GPU overclock settings requires administrator rights.** On Windows, approve setup of the tuning service from GPU Tuning in Settings. On Linux, the separate helper setup provides unattended tuning after one administrator approval.

**Mining-only tuning:** During normal Pause or Stop, RellikRig clears its own clock overrides so your existing GPU settings can take over again. On Windows, RellikRig hands control back to MSI Afterburner when the tuning session ends. The Linux options to suspend LACT affect **all GPUs**, as labeled in Settings. Driver failures can still require manual recovery.

#### Benchmarks you can compare later

- **30-minute profile benchmarks:** Compare hashrate, power, efficiency, and temperature over a longer run.
- **Live measurements and saved history:** Review results later when choosing a profile.
- **Keep interrupted results:** Measurements are preserved if a benchmark ends before it finishes.

#### Live profile examples

**Fastest**

![RellikRig dashboard mining with the Fastest profile](docs/media/profile-fastest-5080.png)

**Efficient**

![RellikRig dashboard mining with the Efficient profile](docs/media/profile-efficient-5080.png)

#### 30-minute benchmark results

These results are from three completed 30-minute stability benchmarks on one NVIDIA GeForce RTX 5080 using a Windows v1.41 Beta test build. Values are measured averages. The distributed executable contains the same tested mining and tuning components; later outer interface changes were tested separately.

| Auto Tune profile | Pearl hashrate | Board power | Efficiency | GPU temperature |
|---|---:|---:|---:|---:|
| Fastest | 253.50 TH/s | 386.29 W | 656.26 GH/W | 74.72 °C |
| Balanced | 241.10 TH/s | 305.98 W | 787.97 GH/W | 67.35 °C |
| Efficient | 232.32 TH/s | 270.00 W | 860.46 GH/W | 64.27 °C |

Results vary with the GPU, drivers, cooling, power limits, and workload.

![30-minute benchmark results showing Fastest and Balanced profiles](docs/media/benchmark-30-minute-results.png)

![30-minute benchmark results and performance history](docs/media/benchmark-30-minute-history.png)

#### Better recovery when a run hits trouble

- **Worker retries:** GPU workers keep retrying after disconnects and recoverable mining errors.
- **Remember failed settings:** Auto Tune records settings that fail, helping it avoid repeating the same bad combination.
- **Return to a working profile:** When recovery succeeds, tuning returns to the last stable clocks. A driver that remains unavailable may still need a reboot.

Grouped settings, the first-run wallet reminder, diagnostics ZIPs, basic charts, and manual update checks remain available. These build on earlier releases.

### Download and quick start

**Current release: [RellikRig v1.51](https://github.com/RellikRig/RellikRig-Pearl/releases/tag/v1.51)**

[Linux AppImage](https://github.com/RellikRig/RellikRig-Pearl/releases/download/v1.51/RellikRig-Desktop-Linux-1.51-r39-x86_64.AppImage) · [Headless Ubuntu/Debian .deb](https://github.com/RellikRig/RellikRig-Pearl/releases/download/v1.51/rellikrig-headless-lan_1.51-39_amd64.deb) · [Windows installer](https://github.com/RellikRig/RellikRig-Pearl/releases/download/v1.51/RellikRig-Windows-1.51-r36-x64-Setup.exe) · [SHA-256 checksums](https://github.com/RellikRig/RellikRig-Pearl/releases/download/v1.51/SHA256SUMS.txt)

#### Clone the GitHub repository

The public Git repository contains documentation and screenshots, not the compiled miner. Cloning is optional; use the installers below to run RellikRig.

```sh
git clone --depth 1 https://github.com/RellikRig/RellikRig-Pearl.git
cd RellikRig-Pearl
```

#### Linux desktop: AppImage (x86-64)

Requires glibc 2.38 or newer and a working NVIDIA driver. Run as your normal user. The last line verifies the download before making it executable and opening it.

```sh
curl -fLO https://github.com/RellikRig/RellikRig-Pearl/releases/download/v1.51/RellikRig-Desktop-Linux-1.51-r39-x86_64.AppImage
curl -fLO https://github.com/RellikRig/RellikRig-Pearl/releases/download/v1.51/SHA256SUMS.txt
grep -F '  RellikRig-Desktop-Linux-1.51-r39-x86_64.AppImage' SHA256SUMS.txt | sha256sum -c - &&
  chmod +x RellikRig-Desktop-Linux-1.51-r39-x86_64.AppImage &&
  ./RellikRig-Desktop-Linux-1.51-r39-x86_64.AppImage
```

#### Windows: installer (x64)

Download and open the Windows installer from the link above, or run this in PowerShell. It checks the download before launching Setup.

```powershell
$file = 'RellikRig-Windows-1.51-r36-x64-Setup.exe'
Invoke-WebRequest -Uri 'https://github.com/RellikRig/RellikRig-Pearl/releases/download/v1.51/RellikRig-Windows-1.51-r36-x64-Setup.exe' -OutFile $file -ErrorAction Stop
$sha = (Get-FileHash -Path $file -Algorithm SHA256 -ErrorAction Stop).Hash
if ($sha -ne 'e6c887ea85af65028834f1feec72924930dc5ebe278513f2248a32c71fe1baa4') { throw 'RellikRig installer checksum mismatch' }
Start-Process -FilePath (Join-Path $PWD.Path $file) -Wait
```

After opening the app, go to **Settings → Pool**, select NEB, QTC, or Pearl, and enter your own wallet address for that coin. To merge-mine Pearl + NOCK, configure NOCK under **Settings → Merge Mining**. Select your GPUs, save, and click **Start miner**.

### Headless Ubuntu installation

Install the v1.51 `.deb` on an amd64 Ubuntu 24.04+ server (or compatible Debian-based system with systemd and glibc 2.38+). No desktop, VNC, or Git clone is required.

**1. From your PC, connect over SSH.** Replace `rig` and `192.168.1.50` throughout with the rig’s actual Ubuntu username and private LAN IP.

```sh
ssh rig@192.168.1.50
```

If SSH isn’t set up yet, run `sudo apt update && sudo apt install openssh-server` and `sudo systemctl enable --now ssh` at the rig’s console first. Use `hostname -I` to find its LAN IP.

**2. In the SSH session, check the driver, download, verify, and install.** `nvidia-smi` should list your GPUs before you proceed. The package normally picks up your rig account and LAN IP, then starts the dashboard on HTTPS port 443.

```sh
nvidia-smi
sudo apt update
sudo apt install -y curl
curl -fLO https://github.com/RellikRig/RellikRig-Pearl/releases/download/v1.51/rellikrig-headless-lan_1.51-39_amd64.deb
curl -fLO https://github.com/RellikRig/RellikRig-Pearl/releases/download/v1.51/SHA256SUMS.txt
grep -F '  rellikrig-headless-lan_1.51-39_amd64.deb' SHA256SUMS.txt | sha256sum -c - &&
  sudo apt install ./rellikrig-headless-lan_1.51-39_amd64.deb
systemctl is-active rellikrig-headless.service
```

If the service is already active, skip setup. Run the following only when a **fresh install** asks for an account or LAN address. Run it in the Ubuntu SSH session as the normal Linux user who should own the service, not as root. `id -un` shows the account the command will use.

```sh
id -un
hostname -I
printf 'Rig LAN IP: '
IFS= read -r RIG_IP
sudo rellikrig-headless-lan-setup --user "$(id -un)" --bind "$RIG_IP" --password-in-browser
```

For an existing custom service, check the installed package and which program systemd actually starts before using its upgrade procedure. These checks do not restart it:

```sh
dpkg-query -W rellikrig-headless-lan
systemctl show rellikrig-headless.service -p User -p ExecStart -p FragmentPath -p DropInPaths
```

**3. Open the dashboard.** If the dashboard asks for a first-time setup code, run `rellikrig-cli setup-code` as the service account on the rig. Open `https://<rig-LAN-IP>` in a browser on the same LAN. Verify the installer’s certificate fingerprint before trusting the rig’s local certificate. Enter the setup code and create a password, then configure your wallet and pool and start mining. No router port forwarding is needed.

#### Headless dashboard preview

These screenshots are from v1.41 Beta. The miner continues running when you close the browser or disconnect SSH.

![RellikRig headless dashboard with live GPU statistics and console](docs/media/headless-dashboard.jpg)

![Headless GPU tuning with saved profiles, current settings and live readings](docs/media/headless-autotune.jpg)

![Headless benchmark history with the selected profile’s saved clock settings](docs/media/headless-benchmarks.jpg)

[v1.51 release notes](https://github.com/RellikRig/RellikRig-Pearl/releases/tag/v1.51) · [Earlier v1.41 headless install guide](headless-web/INSTALL-UBUNTU.md)

<details>
<summary><strong>Earlier Windows, Linux, and macOS downloads</strong></summary>

These are earlier, separate releases. Windows, Linux, and macOS support differs by version and hardware.

| Platform | Earlier download | Version |
|---|---|---|
| Windows x64 | [Portable EXE](https://github.com/RellikRig/RellikRig-Pearl/releases/download/v1.23b-rc/RellikRig-Windows-1.23b-RC.exe) | v1.23b RC |
| Linux x86-64 | [AppImage](https://github.com/RellikRig/RellikRig-Pearl/releases/download/v1.23b-rc/RellikRig-1.23b-x86_64.AppImage) | v1.23b |
| Ubuntu amd64 | [DEB package](https://github.com/RellikRig/RellikRig-Pearl/releases/download/v1.23b-rc/rellikrig_1.23b_amd64.deb) | v1.23b |
| macOS Apple Silicon | [Earlier preview assets](https://github.com/RellikRig/RellikRig-Pearl/releases/tag/v1.23a-rc1#assets) | v1.23a RC1 |

Use the checksum list for the exact release: [v1.23b SHA256SUMS](https://github.com/RellikRig/RellikRig-Pearl/releases/download/v1.23b-rc/SHA256SUMS) or the [v1.23a RC1 assets](https://github.com/RellikRig/RellikRig-Pearl/releases/tag/v1.23a-rc1#assets). [v1.22 downloads](https://github.com/RellikRig/RellikRig-Pearl/releases/tag/v1.22) also remain available.

</details>

---

### Hardware and testing

The v1.4 beta release describes Linux Auto Tune support for **GeForce RTX 20, 30, 40, and 50 series**. Available tuning controls depend on the individual GPU and driver.

Windows RTX 5080 testing included a 30-minute Fastest run with 115 pool-confirmed NOCK receipts and a separate 30-minute Balanced run. Windows physical qualification of the RTX 3070 and RTX 2070 remains pending.

The supplied interface previews show an **RTX 5080 and two RTX 3070s** with independent controls and pool assignments. Earlier per-card mining profile work was tested on the **RTX 2070, RTX 3070, and RTX 5080**. These observations do not establish that every model or combination has been tested, or that every card has completed a long Auto Tune run.

<details>
<summary><strong>Earlier v1.23b testing</strong></summary>

- **Garuda Linux:** The v1.23b AppImage was tested on Garuda.
- **Ubuntu 24.04:** The v1.23b AppImage and DEB passed container startup checks. Those checks do not establish live GPU mining on Ubuntu or test the newer v1.4 packages.
- **Windows:** In v1.23b, RTX 3070 and RTX 5080 workers started. The RTX 2070 passed offline proof and local submission checks; live Windows mining on that card was not verified for that build.

</details>

<details>
<summary><strong>Earlier NVIDIA benchmarks</strong></summary>

| GPU | VRAM | Observed Pearl hashrate |
|---|---|---|
| NVIDIA H100 SXM | 80 GB | 221.98 TH/s |
| NVIDIA RTX PRO 4500 Blackwell | 32 GB | 154.96 TH/s |
| NVIDIA RTX A6000 | 48 GB | 89.13 TH/s |

These historical results are not v1.4 Auto Tune benchmarks.

</details>

Results vary with drivers, power limits, cooling, and workload. A saved profile is a measured result, not a guarantee of speed, stability, uptime, or earnings.

### Features

- Native RellikRig mining engine for NVIDIA GPUs on Windows/Linux, with version-specific platform support
- Independent GPU selection, per-card stats, and remembered settings
- Per-GPU pool choices and Live Auto Tune in v1.41 Beta, with hardware testing varying by platform
- Live dashboard, smoothed efficiency readings, and an expandable console
- Primary and backup pool settings
- Idle-aware mining, pause/resume, and system tray controls
- Optional start-on-launch
- Mining calculator, benchmarks, and saved performance history
- Grouped settings, a first-run wallet reminder, and diagnostics export
- Optional **NOCK merge mining (beta)**
- Persistent settings and mining totals outside the install folder

---

### What is Merge Mining?

Merge mining uses shared GPU work to submit work for **Pearl and NOCK** without adding another GPU.

- Pearl is the primary coin.
- When compatible NOCK work is available, the miner can also submit work for NOCK.
- Rewards depend on accepted work and the applicable pool rules. Speed, power use, and earnings vary.

NOCK remains in **beta**. Mining can fall back to Pearl only, and NOCK statistics can lag or be unavailable.

---

### Fees

| Where a GPU mines | RellikRig developer fee |
|---|---|
| Rellik Pool | **0%** |
| Other pools | **2%** |

Pool fees are separate. The official Rellik Pool currently charges **1%**. With per-GPU pools, the developer fee follows the pool each card uses.

---

### NOCK Merge Mining (Beta)

1. Open **Settings → Merge Mining**.
2. Enable **Pearl + NOCK**.
3. Enter your own NOCK receiving address.
4. Save your settings and apply them to the mining session.

The dashboard shows which GPUs have NOCK jobs. Local shared work may be shown in MAC/s or TMAC/s; **that activity is separate from verified, committed NOCK receipts**. Receipts are attributed per card when known, or shown as shared receipts otherwise.

**An incoming job is not a confirmed receipt, and a receipt is not a wallet payment.** Check pool credit and payouts separately. Selecting a Pearl pool for a card does not by itself establish NOCK support on that pool.

---

### Important Notes

- **v1.51 includes Linux and Windows downloads.** No new macOS package is included.
- **Auto Tune changes GPU clocks.** Stability checks can catch failed settings, but some driver failures still need a reboot. Recovery is not guaranteed.
- **Use your own receiving addresses.** Review saved wallet and pool settings before starting.
- **Use a recent NVIDIA driver** and the tuning controls supported by your card.
- Download only from the official repository and verify the matching checksums. Follow the known issues for the exact release you use.
- This is closed-source software.

---

### Support & Contact

Report issues to **[rellikdev@gmail.com](mailto:rellikdev@gmail.com)**. Include the app version, operating system, GPU and driver, pool, and what happened. For a tuning issue, say which card and profile were selected.

Use **Save diagnostics ZIP** or **Submit Diagnostics** in Settings when helpful. Review the file before sharing and remove wallet addresses, account details, private paths, and credentials. Never share private keys or seed phrases.

- **Email:** [rellikdev@gmail.com](mailto:rellikdev@gmail.com)
- **X:** [@rellikdev](https://x.com/rellikdev)
- **TikTok:** [@rellik.dev](https://www.tiktok.com/@rellik.dev)
- **Reddit:** [u/RellikDev](https://www.reddit.com/u/RellikDev)
- Additional support details: [SUPPORT.md](SUPPORT.md)

---

[Proprietary license and third-party notices](LICENSING.md)

