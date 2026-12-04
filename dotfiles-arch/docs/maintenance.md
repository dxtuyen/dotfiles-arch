# Bảo trì

Đọc [Arch News](https://archlinux.org/news/) trước khi nâng cấp. Kiểm tra ESP đang mount tại `/boot` để kernel và initramfs được ghi vào đúng nơi.

```bash
findmnt /boot
paru
```

`paru` không có đối số chạy nâng cấp toàn hệ thống (`-Syu`), gồm kho chính thức
và AUR. Trên máy này, `/etc/paru.conf` bật `Devel` nên Paru còn dò commit mới
của gói VCS như `*-git`; nó sẽ hỏi review recipe theo cấu hình hiện có. Trên
máy mới, chạy `sudoedit /etc/paru.conf` một lần và bật dòng `Devel` để `paru`
một mình cũng kiểm tra gói `-git`. Nếu chưa cấu hình, dùng
`paru -Syu --devel --review` cho lần đó.

Sau khi nâng cấp, xem các file `.pacnew` bằng `pacdiff`. Nếu ứng dụng AUR báo
thiếu thư viện sau full upgrade, kiểm tra gói cần build
lại bằng `checkrebuild`. Xem [ghi chú package](packages.md).

## Kiểm tra khi có lỗi

```bash
~/dotfiles-arch/check-health.sh
systemctl --failed
systemctl --user --failed
```

Đọc log đúng dịch vụ và lần boot, ví dụ `journalctl -b -u greetd` hoặc `journalctl --user -b -u waybar`. Với lỗi khởi động, dùng [hướng dẫn cứu từ USB](installation.md#11-nếu-không-vào-được-desktop).

## Dữ liệu cần sao lưu

Git giữ phiên bản của những file đã track. Sao lưu riêng từ điển, collection Anki, khóa SSH, dữ liệu ứng dụng và máy ảo. File trong `~/dotfiles-arch/system/` là bản nguồn. Khi cập nhật policy, so với file ở `/etc` và sao lưu các chỉnh sửa riêng trước khi áp dụng.
