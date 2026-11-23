# Chapter 1 & 2
Run `version-check.sh`

## Chapter 1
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
```
boot/
├ efi/
bin/ -> /usr/bin
home/
├ superuser/ 
└ recovery/
opt/                            - often for 
tmp/
spoof/                          
├ .private/                     - spoofs identity when interating with "Trusted Platform" chips
├ net/                          - PROPRIATARY & free
├ disk/                         - PROPRIATARY & free
├ hrd/                          - PROPRIATARY
├ tele/                         - $10,000 dollars for latest version. Taken 
└ vm/                           - free. emergency KVMs that can be booted with a single command
usr/
├ bin/                          - /usr/bin should not be writeable
├ sbin/ -> bin                  - system binaries are mirrored from /usr/bin
├ include/                      - development headers
├ lib/                          - dynamic and static libraries
├ lib32/ -> lib                 - dynamic and static libraries for x86 and i386
├ lib64/ -> lib                 - dynamic and static libraries for x86_64,  amd64, and aarm64
├ local/                        - a place for system administrators to install packages system-wide
├ share/                        - stores read-only, architecture-independent data files shared across programs and users on Unix and Linux systems
  ├ man/                        - manpages
  ├ doc/                        - Package documentation, licensing documentation, and readmes
  ├ ~private/                    - non-readable and non-writeable directory. store's DRM files
├ shared/ -> share/ - typo fix
└ src/                          - source code-for the distro and packages
``

###  Disk Structure
Example disk structure
```
Number  Start (sector)    End (sector)        Size   Code  Name
   1            2048           22527       10.0 MiB  EF00  EFI system partition
   2           22528           24575     1024.0 KiB  EF02  BIOS boot partition
   3           24576         1048575      500.0 MiB  8300  /boot
   4         1048576         5242879        2.0 GiB  8200  swap
   5         5242880        89128959       40.0 GiB  8300  lfs-new (TODO: rename to distro-update)
   6        89128960       173015039       40.0 GiB  8300  /home
```
```
```

1. The partition table is a GUID Partition Table (GPT).

Both EFI and BIOS Boot partitions are present, although only one will be used. Which is used depends on the system firmware. If the system is old, it will not have UEFI capabilities at all. Some later systems can disable UEFI through the firmware setup by disabling "Secure Boot" and enabling "Legacy Support" or "CSM" (Compatibility Support Module). If you know in advance which mode you will use, the other partition can be omitted.

The EFI partition must be formatted as VFAT.

The BIOS partition is not formatted. BIOS is an execution environment protocol

The swap partition must be initialized. (TODO: No swap)

The /boot partition can be formatted as ext2 since it is rarely written (and then only by root) and does not need a journal. (WHY?)

The recommendation for all other partitions is to use ext4 formatting.

Another partition can be added for installing the "host" system for building LFS. A minimal sized partition, 10 GiB, should be sufficient. If you are building the system using a LiveCD, a host partition may not be required.

