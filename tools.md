# `mkfs`
Disk formatting tool

## Flags
- `-v` : verbose
- `-t` : type (`ext4`, `xfs`, `vfat`, `btrfs`, `exfat`)
- `-L` : label (up to 6 chars)
- `-n` :  name. Different than `-L` depending on filesystem implementation
- `-F` : FAT block-size??

`sudo mkfs -v -t ext4 -L LINUX /dev/<xxx>`

# `lsblk`
List block devices linked to the `/dev` directory

# `umount`
- make sure no processes are using the device

# `mount`

# `parted`
A CLI Shell for formatting disk partitions. When sub-diving/partitioning the partitions will match the `FS_type` of the primary partition table


#### Specify the Partition Table Format
`(parted) mklabel gpt`
`(parted) mklabel msdos`

#### Specify the disk partition distribution with 
`(parted) mkpart primary <FS TYPE> <START> <END>`
- `<END>` = `MiB` | `GB`
- `<START>` = `MiB` | `GB`


`(parted) mkpart primary <FS TYPE> <START> <END>`

You can also specify...
- `ext2`, `ext3`, `ext4` : Standard Linux filesystems (all three map to the same Linux filesystem partition GUID/ID)
- `xfs` : High-performance journaling filesystem common on enterprise Linux
- `btrfs` : Copy-on-write (CoW) Linux filesystem
- `linux-swap` (or linux-swap(v1)): Sets the partition type specifically for Linux swap space.
- `reiserfs`, `jfs`, `nilfs2`: Older or specialized Linux filesystems.

Cross-platform and Windows
- `fat32`, `fat16`: Used for EFI System Partitions (ESP), USB flash drives, and cross-platform compatibility.
- `ntfs`: Standard Windows filesystem (sets the Microsoft Basic Data partition type).
- `exfat`: Flash-friendly cross-platform filesystem (supported in newer versions of parted; maps to Microsoft Basic Data).
- `udf`: Universal Disk Format (typically used for optical media or specific cross-platform volumes).

Apple and Legacy Unix
- `hfs`, hfs+, hfsx: Legacy macOS filesystems.
- `apfs`: Apple File System (supported in newer versions of parted).
- `ufs`: Unix File System (used by FreeBSD/Solaris).
- `zfs`: Zettabyte File System.


#### Setting a name for the partition
`(parted) name <ID> <NAME>`

#### Creating an EFI System Partition
`(parted) set <NUMBER> esp on`

#### Setting a partition bootable
`(parted) set <NUMBER> boot on`
`(parted) quit`

#### `umask`
Ensures kernel filesystem operations follow a permissions structure

##### `umask 022`
New files and directories are writable ONLY by the owner, but are readable and searchable (only for directories) by anyone
- assuming default modes are used by the open(2) system call, new files will end up with permission mode 644 and directories with mode 755
