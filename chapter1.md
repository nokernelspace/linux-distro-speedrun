## Chapter 1
Run `version-check.sh` to check for the following tools
```
```
Bash-3.2 (/bin/sh should be a symbolic or hard link to bash)

Binutils-2.13.1 (Versions greater than 2.47 may not work as they have not been tested)

Bison-2.7 (/usr/bin/yacc should be a link to bison or a small script that executes bison)

GNU Coreutils-8.1 or Uutils Coreutils-0.8

Diffutils-2.8.1

Findutils-4.2.31

Gawk-4.0.1 (/usr/bin/awk should be a link to gawk)

GCC-5.4 including the C++ compiler, g++ (Versions greater than 16.2.0 may not work as they have not been tested). C and C++ standard libraries (with headers) must also be present so the C++ compiler can build hosted programs

Grep-2.5.1a

Gzip-1.3.12

Linux Kernel-5.10

M4-1.4.10

Make-4.0

Patch-2.5.4

Perl-5.8.8

Python-3.4

Sed-4.1.5

Tar-1.22

Texinfo-5.0

Xz-5.0.0

```
```
```
```


### Overview
1. Chapters 1-4 we're building the root file-system on the host in `/mnt/lfs` as well as setting up permission structures and following POISX security paradigms by creating the `lsf` user
  - We'll need to set the `LFS` environment variable for the `root` user
1. In Chapters 5-6 we will be operating on  `/mnt/lfs` as the `lsf` user 
1. In Chapters 7-10 we will `chroot` into the `/mnt/lfs` and be operating as the `root` user

## Chapter 2
- Minimum Required Space is ~20GB
- Swap partition is traditionally 2x Physical RAM
- Bootloader Protocols
  - The book uses `GRUB`
  - BIOS
    - Often only supported in 2026 with the `Legacy Boot` option
    - sidenotes
      - `yo` uses `GRUB`  on `x86`` and `i386` and 
      - `yo` uses `yote`  on `x86_64` and 
      - `yo` uses `yert`  on `aarm64` and 
  - EFI System Partition (`ESP`)
    - Recommended sizing is `20MB - 128MB ~ 256 MB`
    - The partition label should be `EFI System` if using `fdisk`
    - For `GRUB` the `EFI System` partition should be located at `/boot/efi`
    - sidenotes
      - `yo` uses `GRUB` for `UEFI`
      - Required when booting system with `UEFI`
      - Also implements code-signing

### Directory structure
Number  Start (sector)    End (sector)        Size   Code  Name
   1            2048           22527       10.0 MiB  EF00  EFI system partition
   2           22528           24575     1024.0 KiB  EF02  BIOS boot partition
   3           24576         1048575      500.0 MiB  8300  /boot
   4         1048576         5242879        2.0 GiB  8200  swap
   5         5242880        89128959       40.0 GiB  8300  lfs-new (TODO: rename to distro-update)
   6        89128960       173015039       40.0 GiB  8300  /home

For a 64GB drive
1.  0.7% for ~500MB
2. 1.5% for ~1GB for recovery
3. 97.8% for the remaining /home partition



1. The partition table is a GUID Partition Table (GPT).

Both EFI and BIOS Boot partitions are present, although only one will be used. Which is used depends on the system firmware. If the system is old, it will not have UEFI capabilities at all. Some later systems can disable UEFI through the firmware setup by disabling "Secure Boot" and enabling "Legacy Support" or "CSM" (Compatibility Support Module). If you know in advance which mode you will use, the other partition can be omitted.

The EFI partition must be formatted as VFAT.

The BIOS partition is not formatted. BIOS is an execution environment protocol

The swap partition must be initialized. (TODO: No swap)

The /boot partition can be formatted as ext2 since it is rarely written (and then only by root) and does not need a journal. (WHY?)

The recommendation for all other partitions is to use ext4 formatting.

Another partition can be added for installing the "host" system for building LFS. A minimal sized partition, 10 GiB, should be sufficient. If you are building the system using a LiveCD, a host partition may not be required.


### Filesystems We Will be Using
```
```
ext2
is suitable for small partitions that are updated infrequently such as /boot.

ext3
is an upgrade to ext2 that includes a journal to help recover the partition's status in the case of an unclean shutdown. It is commonly used as a general purpose file system.

ext4
is the latest version of the ext family of file systems. It provides several new capabilities including nano-second timestamps, creation and use of very large files (up to 16 TB), and speed improvements.
```

## 2.5 Creating a File System on the Partition
`mkfs -v -t ext4 /dev/<xxxx> -L <VOLUME NAME>`

If you want a swap partition use 
`mkswap /dev/sdXX` to format the partition accordingly`

