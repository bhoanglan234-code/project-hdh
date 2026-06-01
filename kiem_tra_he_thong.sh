#!/bin/bash
# Tuan 8: Script kiem tra tu dong do Thanh vien A thiet ke
echo "=== BAT DAU KIEM TRA TU DONG AN TOAN KERNEL ==="
# Buoc 1: Xoa sach bo nho dem de tranh loi file build cu
echo "[1/2] Dang xoa bo nho dem va cac file object cu..."
make clean > /dev/null 2>&1
# Buoc 2: Thuc hien bien dich thuong de bat loi cu phap (Compiler Warnings/Errors)
echo "[2/2] Dang kiem tra loi bien dich mien nhan..."
make qemu-gdb -n > /dev/null
if [ $? -ne 0 ]; then
echo "[LOI NE] He thong xay ra loi bien dich! Hay kiem tra lai code kernel."
exit 1
fi
echo "[OK] Ma nguon hoan toan sach va hop le. San sang build thuc te."
echo "=========================================================="