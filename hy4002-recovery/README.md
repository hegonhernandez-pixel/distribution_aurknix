# Aurknix USB Recovery v0.2
Diagnostic media only; not a bootable or signed recovery image. No device writes, forced reboot, management bypass or foreign bootloader execution.

Observed USB: 18d1:4ee1 MTP. Amlogic 1b8e:c003 and c004 not observed. MTP is not a boot protocol.

Profiles (reference only):
- Skyworth HP40A: manufacturer recovery documentation and exact signed HY4002 firmware required; locally created check_udisk.cfg is not OEM evidence.
- Khadas VIM3L: documented Pyamlboot G12/SM1 reference; not interchangeable firmware.
- Odroid N2: documented Pyamlboot G12B reference; not interchangeable firmware.

Upstream: https://github.com/superna9999/pyamlboot

Host diagnostics: lsusb; lsusb -t; lsblk -o NAME,SIZE,TRAN,FSTYPE,LABEL. Record current Android error and use supported recovery or settings menu if offered; do not factory reset without consent.

CI builds a FAT diagnostic image only, without boot code, and checks filesystem integrity and checksums. Physical compatibility remains unverified.
