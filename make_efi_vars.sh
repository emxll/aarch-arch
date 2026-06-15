rm varstore.img efi.img
truncate -s 64m varstore.img
truncate -s 64m efi.img
dd if=QEMU_EFI.fd of=efi.img conv=notrunc
