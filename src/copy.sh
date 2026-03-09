IMG=/home/j03/tmp/infos.img
ISO=/nix/store/9kl8ymmi4iavjm5lsj54gj569djmxmn7-nixos-25.11pre-git-x86_64-linux.iso/iso/nixos-25.11pre-git-x86_64-linux.iso
USER=j03
PART=4

umount /run/media/$USER/*

function copy() {
  set -e

  DEV=$1
  MNT="/tmp/$(echo $DEV | shasum | cut -d' ' -f1 )"
  echo $DEV $MNT
  mkdir $MNT || true

  sudo dd if=$IMG of=$DEV bs=100M count=15 status=progress
  sync; sleep 10; ls $DEV-part$PART

  sudo mkfs.ext4 -F $DEV-part$PART
  sync; sleep 10
  sudo mount $DEV-part$PART $MNT/

  sudo mkdir $MNT/admin
  sudo chown $USER: $MNT/admin

  sudo mkdir $MNT/iso
  sudo cp $ISO $MNT/iso/

  sync
  sudo umount $MNT
  echo DONE: $DEV
}

for DEV in $(ls /dev/disk/by-id/usb-Intenso_Office_Line*-0:0); do
  copy $DEV &
done

echo wait
wait
echo done
