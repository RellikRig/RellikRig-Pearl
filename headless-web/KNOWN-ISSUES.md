# Headless v1.41 Beta — known issues

The r2 package fixes clean-install account profile setup, user-service access, temporary extraction visibility and inherited HTTPS port capabilities. The SM75 engine and kernels are included and unchanged.

A physical RTX 2070 test connected and produced approximately 40.5–41 TH/s, with eight accepted Pearl shares, no rejected Pearl shares and one confirmed NOCK receipt in its owned controller status. After approximately 3 minutes 43 seconds, the native merge gate stopped on its lease-publication lock deadline. The guard then reported incomplete ownership/cleanup evidence and held further work. Process/GPU inspection showed the GPU idle afterward. The exact underlying cause of the lock contention has not been established.

Do not interpret this startup test as a 30-minute stability check or sustained unattended RTX 2070 merge-mining qualification. No admission, lease deadline, ownership check or cleanup guard was bypassed. Failure records were retained. The longer-run stop remains unresolved.

The existing two-RTX-3070 Fastest stability results and their original hardware limits remain as recorded in VALIDATION.md. This issue does not establish an RTX 3070 failure.
