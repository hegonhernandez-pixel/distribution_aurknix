# Comparative firmware engineering plan

Goal: recover supported local settings on personal HY4002 without altering internal storage or bypassing device management.

1. Inventory baseline local image, original firmware and configuration, hashes, partition tables, DTB and image headers. Originals are not accessible from this connector; require user-provided artifacts. Do not treat locally authored CFG as OEM evidence.
2. Independently inventory Skyworth HP40A, Khadas VIM3L and Odroid N2 reference formats. Document source revision, license, board ID, SoC, ABI, boot stages, signatures and partition boundaries. No foreign executable components transferred.
3. Compare baseline to references and references to baseline at format level; record common and board-specific fields. Keep boot, configuration and host diagnostic journal separate. Journal is a host log, not a boot instruction.
4. Define three independent CI validation profiles for static inspection of authorized artifacts. Require exact target and provenance before any recovery image can be considered deployable. Use supported manufacturer recovery mechanisms only.
5. Validate hashes, headers, sizes, bounds, checksums and filesystem integrity. Missing inputs are blockers, not successful builds. Do not generate artificial failures to trigger recovery or bypass management.
6. Once validated, remove redundant diagnostic components one at a time and rerun static tests. Hardware tests require separate explicit permission before writing media or changing boot/firmware.

Current baseline: existing diagnostic FAT image workflow is not a bootable recovery workflow. USB 18d1:4ee1 observed; Amlogic USB boot protocol not confirmed. Three executable recovery builds are blocked by missing verified HY4002 components and supported recovery documentation.

Engineering preferences: use Skillest and Skillest Bridge, Agent Skills and Superpowers when available; verify actual tool availability and preserve evidence in GitHub/Cortex. No claim of permanent plugin activation.
