BYTES=$(lsblk -b -dn -o SIZE $1)
echo "Decimal GB: $(awk "BEGIN {printf \"%.2f\", $BYTES / 1000000000}")"
echo "Binary GiB:  $(awk "BEGIN {printf \"%.2f\", $BYTES / 1073741824}")"
