#!/bin/bash
# Tuan 8: Script dong goi san pham do Thanh vien C thiet ke
echo "=== BAT DAU QUY TRINH DONG GOI MA NGUON SUBMISSION ==="
# Lam sach cac file nhi phan (.o, .d, fs.img) de giam dung luong file nop bai
make clean
cd ..
# Nen toan bo thu muc cho vao file tar.gz mang ma so de tai cua nhom
tar -czf do_an_hdh_25104.tar.gz xv6-riscv/
if [ $? -eq 0 ]; then
echo "[OK] Da dong goi tap tin thanh cong: do_an_hdh_25104.tar.gz"
echo "Dung luong file toi uu, san sang tai len he thong de nop bai."
else
echo "[LOI] Qua trinh nen file gap su co."
fi
echo "====================================================="