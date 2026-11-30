# v1.41 Beta — Headless RC3

- Compiled headless backend and native Ubuntu installer, with proprietary application source excluded from the download.
- Fresh per-card AutoTune measurements, 10-second screening, 60-second finalist verification and stored 30-minute stability benchmarks.
- Improved thermal restoration, cooldown and intent-aware automatic recovery; fresh critical-temperature default of 85 °C.
- Optional 100% fan safety at 70 °C on supported NVIDIA cards.
- Desktop-style NOCK jobs, shared-work rates and confirmed receipts in the terminal.
- Improved GPU-priority handoff, cleanup visibility, versioned updates and checksum verification.
- Password-protected LAN dashboard, persistent server-side controls, updated SSH installation instructions and screenshots.

---

# v1.41 Beta — Linux

## AutoTune fixes

- Improved Fastest, Balanced, and Efficient profile selection to retain distinct winners when suitable candidates are available.
- Discover clock and memory combinations at each GPU's reported maximum power, then test lower power limits for efficiency.
- Screen settings with 10-second readings and verify finalists with 60-second readings before saving profiles.
- Monitor the selected profile during a 30-minute mining stability test and save the benchmark result for later review.
- Keep tuning progress for resumption, and limit confirmed instability exclusions to the affected combination of settings. A confirmed CUDA or driver failure or a non-stale rejected share can trigger recovery to a known good profile when available.

## Connection fix

- Improved recovery from pool connection failures.

---

# 1.10 — 2026-10-27

## 1.2 — 2026-11-03 — Windows/Linux; NOCK Beta

- Pearl and NOCK dashboards, local GPU telemetry, timestamped terminals and in-app wallet/pool/network pages.
- Updated RR icons and navigation, persistent user data and benchmark history, calculator improvements and Windows installer delivery.
- Pearl plus confirmed NOCK receipt benchmark exports; completed two-hour owner Windows RTX 5080 run recorded in README.
- Bounded endpoint/recovery behavior and strict secure receipt fallback; validated production kernel retained.
- NOCK merge mining remains Beta with intermittent source/binding pauses. No uninterrupted NOCK, block-win or payout guarantee.
- Hash-specific ClamAV scan report publishes standard zero detections and the Windows Nuitka PUA classification without hiding it.
- Mac v1.2 is not included; existing Mac v1.10 remains separate.

Full release with the redesigned RR interface across Windows, Linux, and Apple silicon Mac.

- Expandable RR sidebar; separate Session/Total dashboards; GPU sidebar page and flat settings.
- Live hashrate, one-minute accepted bars, per-share effort bars, one-minute luck line, and four bordered benchmark graph cards in one row.
- Profitability calculator with live/manual inputs, zero-default electricity, saved assumptions, and benchmark selection.
- Named measured benchmarks, coverage/gap/stability statistics, local history, and CSV/JSON exports.
- Celsius/Fahrenheit, hot/near-critical colors, wrapped/window-bounded tooltips, and readable control text.
- Output-only console open by default, compact hide behavior, and verified GitHub ZIP download controls.
- Native mining, GPU selection, pause/resume, idle controls, tray/startup options, local API, diagnostics, pool links retained.

The publisher's PRL address is intentionally prefilled. **Set your own payout address before mining for yourself.** Fresh packages do not automatically start mining.

Native Rellik fee: 0% on pearl.rellik.dev, 2% elsewhere. Pool fees remain separate. Implementation source is not bundled. Mac app is locally signed, not Developer ID notarized.

The repository README includes all current features, platform screenshots, and owner-supplied measured benchmarks: Linux RTX 5080 241.343 TH/s over 10 hours; Windows RTX 5080 240.946 TH/s over 1 hour; Apple M3 Pro 2.899 TH/s over 10 hours and 3.044 TH/s over 1 hour. These are observations, not guaranteed rates; Mac power is whole-system.

Download your platform ZIP and verify it with SHA256SUMS.txt. Extract the entire archive. Stop and exit an earlier miner before installing. The retained native engine may report 1.07 RC in telemetry; this application/download release is 1.10.

---

# Changelog

## 1.0.5 Beta · 2026-10-19

- Clear stale VRAM, efficiency and unavailable GPU readings on the dashboard.
- Show Reconnecting instead of a cached mining rate when the pool connection is lost.
- Recover invalid settings fields without discarding valid preferences and share totals.
- Match tray Start/Stop availability to the active miner and preserve maximized windows when restoring from the tray.

## 1.0.4 Beta · 2026-10-19

- Added an API tab for both engine ports and local summary page links. Running-session links retain the active port until Stop → Start applies saved changes.
- Added a GPU info tab with model, driver, VRAM, load, temperature, fan, power and clock readings, including while mining is stopped.
- Reset settings scroll position when switching tabs and clear unavailable GPU readings instead of retaining stale values.

## 1.0.3 Beta · 2026-10-19

- Added dashboard and tray Pause/Resume controls, preserving active session time, accumulated shares and fee clocks.
- Added optional idle-only mining with a configurable delay, pausing on activity and resuming after idle.
- Added an optional manual-pause resume timer in minutes; Stop cancels automatic resumes.
- Added Windows, X11 and Wayland idle detection; unavailable idle detection keeps automatic mining paused.
- Wait for owned miner cleanup before resuming, without blocking the interface on termination.

## 1.0.2 Beta · 2026-10-19

- Fixed pool website and wallet stats links on Linux by launching the system handler without bundled Qt library/plugin paths.
- Used the Windows system URL/file handler with its normal DLL search path, restoring the app's path afterward.
- Added visible link-launch errors to the console and dashboard status.
- Your pool stats opens the lookup page and copies the active wallet address for pasting there.

## 1.0.1 Beta · 2026-10-19

- Enabled settings editing and saving while mining; the active session keeps its existing engine, connection, monitoring and fee settings until the next manual start.
- Added the save confirmation explaining how to apply settings by stopping and restarting the miner.
- Added console input with Send command / Enter and Send key controls. Commands are passed to the selected miner; supported shortcuts depend on that miner.

## 1.0 Beta 2 · 2026-10-18

- Fixed a Windows startup check that falsely reported unused API ports as occupied.
- Let the native API server report actual bind failures with the operating system error.
- Added regression coverage for Windows socket timeouts, GUI start, real API binding and conflicts.
- Kept the default Rellik TLS pool, fee policy, native CUDA kernels, and layout unchanged.

## 1.0 Beta · 2026-10-18

- Redesigned the Pearl dashboard and dark settings to match pearl.rellik.dev.
- Removed CPU mining engines, controls and payloads from this release.
- Retained the fastest verified native RTX 5080 profile with automatic GPU selection.
- Set native miner allocation to 0% on the Rellik TLS endpoint and 2% elsewhere.
- Retained accumulated mining time and shares, current-session time, tray controls, startup preferences and diagnostics.
- Added screen-bounded console expansion with fixed-size metric cards.
- Published closed-source Windows and Linux binary packages with third-party notices.
