# Headless v1.41 Beta RC3 verification

The distribution contains a compiled native web backend and installer, the v1.41 mining runtime and SM75 resources, embedded interface assets, documentation, third-party notices and SHA-256 manifests. The public RC3 archive excludes raw application source, tests and build files.

## Compiled RC3 package checks

- Ubuntu 24.04 dependency-preloaded, application-clean container installation fixture.
- Runtime and package checksum verification, root-owned helper and validated narrow sudoers entry.
- Normal-user service configuration, runtime ownership and private certificate/key permissions.
- Refusal to replace an active staged runtime.
- Compiled HTTPS startup; first password setup, login, password change and session revocation.
- Embedded web assets, same-service CLI, preferences and redacted diagnostics.
- Browser logout/reconnect, TLS reload without service replacement and duplicate-instance exclusion.
- No raw application source in the archive or nested runtime.

The headless logic has 297 regression tests; the native changes have focused regression coverage and compiled CPU artifact checks. These fixtures do not attach a GPU or establish a new 30-minute hardware qualification of the final compiled RC3 package. Existing recorded RTX 2070/3070 mining observations and 30-minute profile benchmarks apply to their recorded versions, physical cards and settings.

The optional GPU-priority mode starts held and needs a separately qualified local root broker. A pool-specific proof owner is not included. The optional fan safety process requires driver support.
