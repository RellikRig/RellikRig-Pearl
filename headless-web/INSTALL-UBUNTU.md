# Install RellikRig Headless on Ubuntu over SSH

This walkthrough covers a **fresh Ubuntu rig**. The release archive already includes the compiled installer, the mining runtime, GPU helper, web dashboard and CLI.

The example uses Ubuntu username **`user`**, server address **`192.168.1.***`**, and LAN subnet **`192.168.1.0/24`**. Replace `user` and `192.168.1.***` with your actual Ubuntu username and complete rig IP address before running any commands. Use its normal account with sudo privileges. These instructions describe a new rig installation.

Requirements: Ubuntu 24.04 or newer, x86-64/amd64, systemd, physically installed NVIDIA GPUs, a working NVIDIA driver, and a PC on the same LAN. Reserve the rig's address in your router so it stays the same after a reboot.

## 1. Prepare Ubuntu — run on the rig

At the Ubuntu console, install and enable SSH:

```sh
sudo apt update
sudo apt install -y openssh-server
sudo systemctl enable --now ssh
whoami
hostname -I
```

`whoami` gives your username. `hostname -I` shows the rig's addresses; use its LAN address in the commands below. Ubuntu documents the SSH server and secure-copy support in its [OpenSSH guide](https://ubuntu.com/server/docs/how-to/security/openssh-server/).

Check that the NVIDIA driver sees every card:

```sh
nvidia-smi
```

If it already lists your GPUs, continue to step 2. If the driver is missing, install Ubuntu's automatically selected driver, then reboot:

```sh
sudo apt install -y ubuntu-drivers-common
sudo ubuntu-drivers install
sudo reboot
```

After the reboot, run `nvidia-smi` again. Continue once it lists the GPUs. The graphics cards must be installed before automatic driver detection. See Ubuntu's [NVIDIA driver instructions](https://ubuntu.com/server/docs/how-to/graphics/install-nvidia-drivers/) if driver installation or Secure Boot needs attention. A separate CUDA toolkit installation is not required by this bundled runtime.

If UFW is installed, check it:

```sh
sudo ufw status
```

If it reports **active**, allow SSH and the dashboard from your LAN before connecting remotely. This example assumes a `/24` LAN; substitute your actual subnet:

```sh
sudo ufw allow from 192.168.1.0/24 to any port 22 proto tcp
sudo ufw allow from 192.168.1.0/24 to any port 443 proto tcp
```

These are LAN-scoped rules. The installer does not configure UFW. Ubuntu's [firewall guide](https://ubuntu.com/server/docs/how-to/security/firewalls/) explains source-restricted rules.

## 2. Copy the release — run on your PC

Save these two release files in the same folder on your PC:

- `RellikRig-Headless-Linux-1.41-beta-rc3-x86_64.tar.gz`
- `SHA256SUMS-HEADLESS-rc3.txt`

Open a terminal in that folder. For example, if you downloaded them into Downloads:

```sh
cd ~/Downloads
scp RellikRig-Headless-Linux-1.41-beta-rc3-x86_64.tar.gz SHA256SUMS-HEADLESS-rc3.txt user@192.168.1.***:~/
```

Enter the Ubuntu account's SSH password if requested. This copies both files into that account's home directory on the rig. The `scp` and `ssh` commands also work from Windows PowerShell when the OpenSSH client is installed.

## 3. Connect — run on your PC

```sh
ssh user@192.168.1.***
```

You are now typing commands on the Ubuntu rig. Stay logged in as the normal account; the installer uses sudo for the administrator setup.

## 4. Verify, extract and install — run in that SSH session

```sh
cd ~
sha256sum -c SHA256SUMS-HEADLESS-rc3.txt
tar -xzf RellikRig-Headless-Linux-1.41-beta-rc3-x86_64.tar.gz
cd RellikRig-Headless-Linux-1.41-beta-x86_64
sha256sum -c PACKAGE-SHA256SUMS
sudo ./RellikRig-Headless install --user user --bind 192.168.1.*** --hostname "$(hostname -s).local"
```

Both checksum checks should report `OK`. Stop if either reports a mismatch.

Replace `user` and `192.168.1.***` with your rig's username and address. The hostname expression uses the rig's existing hostname; it does not rename the computer.

Enter the Ubuntu sudo password when prompted. The installer installs dependencies, authorizes the GPU tuning helper, installs `rellikrig-cli`, and enables and starts `rellikrig-headless.service`. The dashboard and miner run as the selected normal user. Administrator privileges are required once for installation and overclock-helper setup; RellikRig does not store the sudo password.

Check the service:

```sh
systemctl is-enabled rellikrig-headless.service
systemctl is-active rellikrig-headless.service
```

The expected results are `enabled` and `active`. This means the web service is running. A fresh install starts mining only after you configure it and press Start.

## 5. Open the dashboard — on your PC

Open:

```text
https://192.168.1.***
```

You can also use `https://HOSTNAME.local`, where HOSTNAME is what `hostname -s` printed on the rig. If `.local` resolution is unavailable on the client, use the IP address. HTTPS uses port 443, so no port suffix is needed.

Each rig creates a local self-signed certificate. A new client may show a certificate warning until that rig's public certificate is trusted. To copy the public certificate to your PC, run this in a PC terminal:

```sh
scp user@192.168.1.***:~/.config/rellikrig-headless/server-cert.pem ./rellikrig-server-cert.pem
```

Verify its fingerprint against the rig over SSH before importing it into your browser or operating system's certificate manager:

```sh
ssh user@192.168.1.*** 'openssl x509 -in ~/.config/rellikrig-headless/server-cert.pem -noout -sha256 -fingerprint'
```

Certificate trust is configured separately on each client. The public certificate is sufficient; the private key stays on the rig. The package's README contains additional certificate guidance. No Cloudflare account, public DNS registration or router port forwarding is needed.

## 6. Configure it and start mining — in the browser

1. Create the dashboard password on the first visit. This is separate from the Ubuntu/SSH password.
2. Open Settings, enter the wallet, worker name and pool, and select the GPUs.
3. Click Save settings.
4. Click Start miner.
5. Check for fresh hashrate and an increasing Accepted count on the dashboard.

For AutoTune, open Settings → GPU Tuning, select a card, optionally enable Tune all GPUs, choose Fastest, Balanced or Efficient under Profile after tuning, then click Start Auto Tune. The tuning readout shows progress, requested settings and live readings.

The service continues mining and tuning after you close the browser, disconnect SSH or sign out of the dashboard. It starts at boot and restores the saved Start/Pause/Stop choice. An unresolved GPU recovery journal requires confirmed recovery before mining restarts.

Change the dashboard password under Settings → App.

## Useful SSH commands

Run these as the normal rig account:

```sh
rellikrig-cli status
rellikrig-cli stop
rellikrig-cli start
rellikrig-cli pause
rellikrig-cli resume
```

Check service logs or restart the service:

```sh
systemctl status rellikrig-headless.service --no-pager
journalctl -u rellikrig-headless.service -n 100 --no-pager
sudo systemctl restart rellikrig-headless.service
```

## Upgrading an existing installation

Back up the existing configuration directory, then copy and extract the new release as above. Use the same username, LAN address and configuration directory. Before upgrading, press Stop in the dashboard or run `rellikrig-cli stop`. Wait for workers and tuning helpers to finish recovery, then run the installer. RC3 refuses to replace an active miner or unresolved helper. Start mining again after installation.

The default configuration directory for a fresh install is `~/.config/rellikrig-headless`. If the old installation uses a custom directory, include its exact path:

```sh
sudo ./RellikRig-Headless install --user user --bind 192.168.1.*** --hostname "$(hostname -s).local" --config-dir /absolute/path/to/existing/config
```

The installer preserves existing wallet/pool settings, dashboard password and certificates in that directory. If your existing installation uses a custom configuration directory, keep that same directory during the upgrade. Priority-broker installations require their coordinated broker maintenance procedure; the ordinary installer refuses to change their pinned service identity.

## Optional fan safety

Add `--fan-safety` to the installation command to install a separate root-owned cooling service for each NVIDIA card whose driver exposes fan controls:

```sh
sudo ./RellikRig-Headless install --user user --bind 192.168.1.*** --hostname "$(hostname -s).local" --fan-safety
```

The cooling floor requests 100% fan speed at 70 °C and returns to the driver's automatic policy at 68 °C. It does not change clocks or mining intent. Unsupported fan controls are skipped. It is optional and is not activated by `--stage`. Avoid running a second manual fan controller against the same card.

RC3's fresh dashboard critical-temperature default and fresh experimental SM75 machine ceiling are 85 °C. Existing settings and machine limits are preserved. AutoTune retains its separate, lower 83 °C trial ceiling.
