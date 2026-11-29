export LFS=/mnt/lfs

chown -v $1 $LFS/{usr{,/*},var,etc,tools,sources}
case $(uname -m) in
  x86_64) chown -v $1 $LFS/lib64 ;;
esac
