# Headless beta qualification — 2026-11-29

The headless candidate uses the unchanged published v1.41 Linux controller and AutoTune runner. The web application and CLI share one server-owned process and tuning state. This is a qualified headless beta for the hardware and scope recorded here. The initial qualification preceded public headless publication.

## Physical GPU evidence

RellikServ runs Ubuntu 26.04.1 with NVIDIA 595.91.07 and two RTX 3070s. Mining, web service and tuning coordination run as the normal rig account; only the installed narrow helper receives administrator privileges.

Both cards completed their selected Fastest profile's 30-minute measured stability check by 21:35 UTC. GPU 0 uses +250 MHz core, +200 MHz memory and a 270 W cap. GPU 1 uses +200 MHz core, +50 MHz memory and a 300 W cap. GPU 1's recovery search used an explicit temporary +200 MHz core ceiling; this is restricted qualification, not proof that every higher-offset combination is stable. Both cards had fresh work and accepted shares when the checks completed.

Earlier failed exact combinations were persisted in the desktop-format per-card blacklist. A 297 W / 1800 MHz core-lock / 5001 MHz memory-lock trial fault was recorded before cleanup, skipped by the engine and followed by resumed work. At approximately 20:45 UTC, GPU 1's +250/+250 MHz, 300 W Fastest profile failed with a misaligned-address error. Only that card's failed profile drained; GPU 0 retained its healthy profile. Stale work and uncertain historical settings were not guessed into blacklist entries. Private evidence was retained before maintenance.

## Packaged source and installation

228 automated tests pass locally and on RellikServ. JavaScript/shell syntax and unchanged desktop-module checksums pass. The isolated HTTPS smoke verifies first-use setup, login, password change revoking existing sessions, logout/reconnect, GPU and hardware detection, preferences, redacted diagnostics, TLS reload without restart and CLI access to the same service. It starts no real miner and does not modify the live password or settings.

The full archive with SHA-256 `a90e8ecf21eb3683688e93f130e8da747903dd8b162b4158b32e97bfd04236cb` passed the disposable Ubuntu 24.04 installer fixture, including actual container-interface LAN discovery, private non-root runtime startup, root helper/sudoers permissions and refusal to replace an active runtime during staging. Container fixtures have no real GPUs or systemd boot.

That archive was then installed through its full installer on RellikServ after the live stability check ended. The installer waited for the old service to stop, replaced the runtime, installed the helper and restarted the new service as the normal rig account. Wallet/pool settings, dashboard password, certificate and private key were verified unchanged by hashes. Both selected Fastest profiles reapplied. The installed build switched GPU 1 from Fastest to Efficient while retaining GPU 0’s Fastest selection. Efficient produced fresh work and an accepted share. Pause confirmed stopped workers, no active leases and a clean clock journal; Resume reapplied the selected profiles. GPU 1 was returned to Fastest and both cards were confirmed active before the controlled boot test. Blacklist counts remained unchanged through these deliberate interruptions.

The runtime AppImage SHA-256 is `f4763ddba3f52f349f8eb524ee90853c4714b09f9d41780d84bc9c2a3882d4aa`; the helper installer SHA-256 is `c4fe0e109ecba58568f9d7a3b811a652ba60dda26e33041b5ca2aa817714e8de`. No kernels or mining binaries were rebuilt.

## Feature verification and limits

- Browser fixtures cover viewport-contained sidebar/footer, one-card GPU scrolling with the console open, dark readable controls, live/requested clock readings, saved winners, independent Pearl/NOCK charts, session/total views, calculator persistence and benchmark metadata. A failed manual-profile read clears the previous card's settings and disables Manual while leaving valid saved profiles available.
- LACT handoff uses the unchanged desktop state machine. Fake-service integration covers all-worker/helper drain gates, confirmed service responses, Stop, cancellation, settings restart, shutdown and interrupted ownership recovery. Browser fixtures verify availability, handoff and explicit-recovery states. RellikServ has no LACT daemon; physical LACT service qualification was not performed and its unavailable controls stay disabled.
- Confirmed local GPU/CPU calculation failures and tagged driver faults reach the existing engine fault path even without hashrate. Transient errors and stale-counter resets drain/rearm without creating instability evidence. A previous-good fallback waits for confirmed restoration and fresh original-pool work; its new adapter path has regression coverage.
- A paired NOCK source is needed for live receipt qualification. Missing evidence remains unavailable; wallet totals do not become local session shares.
- Browser layout was verified at 1280 × 720 and 946 × 766. A development-tools fallback was required for the smaller viewport. The compact document had no outer overflow; sidebar and footer remained visible and the GPU panel scrolled independently with the console open.
- The service binds the selected LAN address and enforces its actual subnet. Local self-signed certificate trust must be installed on each client. No Cloudflare enrollment, public DNS registration, router forwarding or public tunnel is configured.

## Boot and final distribution checks

The first controlled boot exposed a DHCP readiness race. The service recovered on retry, and the source was corrected to wait up to 90 seconds for the exact configured LAN interface before starting, without substituting a public bind or a wider subnet. The updated 228-test archive passed the clean installer fixture and the isolated RellikServ HTTPS smoke, then was installed through the full installer.

The second controlled boot started the updated service on its first attempt: its startup preflight waited from 21:45:25 to 21:45:32 UTC for the LAN address, exited successfully, and systemd reported zero restarts. At 21:46:24 UTC both physical cards had fresh work, accepted shares and their selected Fastest profiles active, with no tuning error. Existing settings, password and both TLS files still matched the pre-install hashes.

The final UI follow-up keeps Stop available during explicit LACT recovery, so a user can prevent automatic mining resumption. Browser fixtures verified Stop enabled and Start disabled in that state. This is a presentation change; the already-tested server Stop action owns the persisted intent.

The final distribution contains the same mining runtime, engine and qualified bootstrap/adapter code, plus the UI follow-up and this updated report. Its checksum is recorded separately in SHA256SUMS to avoid a self-referential archive hash. The package remains a beta with the hardware and source-availability limits above; the web dashboard does not establish FP8 fork readiness.

## Benchmark details and documentation follow-up

The web-only follow-up restores separate desktop-style benchmark detail lines from the selected saved record: version, physical GPU UUID, profile, elapsed/measured time, offsets, locks, power limit and PowerMizer when recorded. Missing historical controls are labeled not recorded; current clocks never substitute for historical settings. Short UUID suffixes distinguish identical models in the results table. The Disconnect button is removed and Save diagnostics ZIP is in Settings.

These three static files were deployed atomically to RellikServ while its existing service PID remained unchanged. The live Chrome session displayed both saved RTX 3070 Fastest records with their correct UUIDs and different stored controls (+250/+200 MHz at 270 W, and +200/+50 MHz at 300 W), each with 30:00 measured. Settings visibly contains the diagnostics action and the global footer contains neither diagnostics nor Disconnect. Browser download-event capture timed out, so that browser download is not recorded as a verified export; the existing ZIP/redaction tests cover the unchanged export implementation.

The distribution now includes the Ubuntu SSH copy/install guide. The GitHub README draft includes a Git checkout, verified downloads of the matching published v1.41 runtime/helper, installation, first-password setup and LAN controls. The draft is staged for the headless source publication and has not changed the public README. Native mining binaries, backend logic and the prior physical qualification are unchanged; this follow-up is not a new 30-minute hardware qualification of an entire rebuilt archive.

## Headless packaging revision 2 — fresh RTX 2070 startup

RellikDev exposed clean-install paths the RTX 3070 qualification did not exercise: a root-owned newly created account configuration parent, the missing desktop profile parent used by the managed SM75 controller, missing access to the systemd user bus, private temporary extraction invisible to the separate user service, and HTTPS listener capabilities inherited by the mining controller. The revised installer creates user-owned private configuration parents and a shared private runtime temporary directory, enables the normal user manager without an SSH login, and supplies its explicit runtime/bus environment. PrivateTmp stays enabled. Mining children exec under the same normal UID/PID through setpriv with ambient/inheritable capabilities cleared and no new privileges. The HTTPS server retains only its existing port-binding capability. No kernel, controller, admission rule or GPU cleanup check is changed or bypassed.

The account profile initializer creates only parent directories; the original compiled controller creates its own machine identity and enforces its existing launch checks. Existing profile contents, permissions, credentials and TLS files are preserved. Regression coverage includes fresh account directories, existing configuration preservation, symlink and writable-profile rejection, and the exec boundary's user, PID and capability state. The full local suite contains 237 tests.

RellikDev's RTX 2070 connected to the configured Rellik Pool and produced approximately 40.5–41 TH/s with a pool-accepted Pearl share after these startup fixes. This is a startup/mining check; a 30-minute RTX 2070 AutoTune qualification and live NOCK receipt qualification are not claimed here. The original release archive and checksums remain intact; r2 is a separately named package within the existing v1.41 Beta release.
