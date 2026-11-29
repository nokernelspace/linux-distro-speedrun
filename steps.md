The following are instructions for creating a live bootable volume

# Formatting a volume
The following reformats a volume
1. `sudo wipefs -a /dev/<xxx> 2>/dev/null || true`
1. `sudo wipefs -a /dev/<xxx>`

Chose a file system

Ext4 for compatability with the linux ecosystem
`mkfs -v -t ext4 /dev/<xxxx> -L <VOLUME NAME>`

FAT for outdated cross-platform compatability
`mkfs -v -t FAT /dev/<xxxx> -L <VOLUME NAME>`

(Optional) overwrite date with 0's
`sudo dd if=/dev/zero of=/dev/<xxx> bs=4M conv=fsync status=progress`

`sudo pv -tpreb /dev/sdb | sudo dd of=/dev/sdb bs=4M conv=fsync`

Used `parted` to resize the partitions and apply labels
Just like to crate 3 `/boot`, `/recovery`, and `/` partition

`(parted) mklabel gpt`
`(parted) mkpart "Boot Sector" ext2 0 512MiB`
`(parted) mkpart "Recovery Partition" 512MiB 4096MiB`
`(parted) mkpart "Linux" ext4 4096MiB 100%`
`(parted) set 1 boot on`
`(parted) set 1 esp on`
`(parted) print`
`(parted) quit`

If you want a swap partition use 
`mkswap /dev/sdXX` to format the partition accordingly

# Preparing the host environment


## Setup Patition Structure
1. `mkdir -pv $LFS`
1. `mkdir -pv $LFS/boot`
1. `mkdir -pv $LFS/recovery`
1. `mkdir -pv $LFS/home`
1. `mkfs.ext2 /dev/<xxx>1`
1. `mkfs.ext4 /dev/<xxx>2`
1. `mkfs.ext4 /dev/<xxx>3`
1. `mount -v -t ext2 /dev/<xxx>1 $LFS/boot`
1. `mount -v -t ext4 /dev/<xxx>2 $LFS/recovery`
1. `mount -v -t ext4 /dev/<xxx>3 $LFS`

## Make the Block Device Readable by the Kernel via the Filesystem Table
1. If one of the 3 above commands fails with an `fstab` error run `sudo echo "$(genfstab -U /)" | sudo tee -a /etc/fstab` to regenerate the File-system Table. You will need to install `arch-install-scripts` from the `AUR`
1. From here on out you should use `./mount.sh /dev/<xxx>` & `./unount.sh /dev/<xxx>` to maintain the live distro

## Configure the Permission Structure of the Filetree
1. `mkdir -v $LFS/sources`
1. `chmod -v a+wt $LFS/sources`

## Prepare Building Binaries from Souce on the new Distro
1. Download this [text file](https://www.linuxfromscratch.org/mirrors.html#files) for urls and install `wget`
1. `wget --input-file=wget-list-systemd.txt --continue --directory-prefix=$LFS/sources`
1. (Optional) If you want to validate the `md5` hashes download this file `https://www.linuxfromscratch.org/lfs/view/stable-systemd/md5sums`
1. Set the environmental variable `LFS` with `export LFS=/mnt/lfs`
1. For the rest of the commands I suggest `su` as root
1. `umask 022` (ensures that newly created files and directories are only writable by their owner, but are readable and searchable (only for directories) by anyone)
1. `chown root:root $LFS`
1. `chmod 755 $LFS`
1. `chown root:root $LFS/sources/*`
1. Create distro directories with `sudo LFS=/mnt/lfs ./create_distro_filetree.sh`
1. `<Ctrl> + D` to logout of the `root` user

## Create a toolchain
1. `mkdir -pv $LFS/tools`
1. `groupadd superuser`
1. `useradd -s /bin/bash -g superuser -m -k /dev/null superuser`
1. `passwd superuser`
1. Change the distro filetree ownership with `sudo LFS=/mnt/lfs ./change_filetree_owner.sh superuser`
1. Run `version-check.sh`.