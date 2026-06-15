
# from here:
# sudo efibootmgr -c -d /dev/vdb -p 1 -L "ARCH" -l '\Image' -u 'root=UUID=55a2078a-91bb-4a99-84e8-1cd8d765f10b rw initrd=\initramfs-linux.img quiet'

qemu-system-aarch64 \
  -M virt \
  -accel hvf \
  -cpu max \
  -m 8g \
  -drive if=pflash,format=raw,file=efi.img,readonly=on \
  -drive if=pflash,format=raw,file=varstore.img \
  -cdrom ubuntu-25.04-desktop-arm64.iso \
  -drive if=virtio,format=qcow2,file=main_disk.qcow2 \
  -nographic
#
#
# 
# sudo qemu-system-aarch64 \
#   -M virt \
#   -accel hvf \
#   -cpu max \
#   -smp 8 \
#   -m 12g \
#   -drive if=pflash,format=raw,file=efi.img,readonly=on \
#   -drive if=pflash,format=raw,file=varstore.img \
#   -drive if=virtio,format=qcow2,file=main_disk.qcow2 \
#   -netdev vmnet-shared,id=net0 \
#   -device virtio-net,netdev=net0 \
#   -nographic

