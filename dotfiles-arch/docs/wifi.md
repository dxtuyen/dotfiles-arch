# Wi-Fi và mạng

NetworkManager quản lý Wi-Fi, Ethernet, DHCP và route. NetworkManager nhận DNS
theo từng kết nối rồi chuyển cho `systemd-resolved`; resolved xử lý truy vấn và
cache DNS. `nmtui` là giao diện terminal đi kèm NetworkManager để xem và kết nối
mạng. Cài đặt cần gói `networkmanager` từ kho Arch; `systemd-resolved` có trong
gói `systemd`.

## Kết nối Wi-Fi

Chạy `nmtui`, chọn mạng rồi nhấn Enter. Dùng `nmcli` để xem trạng thái hoặc xử
lý khi giao diện TUI không mở được:

```bash
nmcli device status
nmcli connection show --active
ip -4 route show default
nmcli device show
resolvectl status
getent ahosts archlinux.org
```

Xem log bằng `journalctl -b -u NetworkManager -u systemd-resolved`. NetworkManager
lưu profile kết nối và tự kết nối lại khi mạng đã lưu khả dụng.

## Chuyển từ iwd và systemd-networkd

Đảm bảo gói `networkmanager` đã cài. Thực hiện tại console hoặc giữ
một phiên terminal còn truy cập được, vì đổi dịch vụ quản lý có thể ngắt mạng
trong chốc lát:

```bash
sudo install -D -m 644 "$HOME/dotfiles-arch/system/etc/NetworkManager/conf.d/20-systemd-resolved.conf" /etc/NetworkManager/conf.d/20-systemd-resolved.conf
sudo systemctl disable --now iwd.service systemd-networkd.service
sudo systemctl enable --now systemd-resolved.service
sudo ln -sfn /run/systemd/resolve/stub-resolv.conf /etc/resolv.conf
sudo systemctl enable --now NetworkManager.service
sudo systemctl restart NetworkManager.service
sudo rm -f /etc/iwd/main.conf /etc/systemd/network/20-wifi.network
```

Sau đó kết nối bằng `nmtui` hoặc `nmcli device wifi`. Nhập lại mật khẩu vì
profile iwd cũ không tự chuyển thành profile NetworkManager. Khi đã xác nhận
mạng và DNS chạy, gỡ các gói không dùng nữa:

```bash
sudo pacman -Rns impala iwd
```
