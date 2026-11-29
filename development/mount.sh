export LFS=/mnt/lfs
mkdir -pv $LFS
mkdir -pv $LFS/boot
mkdir -pv $LFS/recovery

sudo umount -v -t ext2 ${1}1 
sudo umount -v -t ext4 ${1}2 
sudo umount -v -t ext4 ${1}3 
