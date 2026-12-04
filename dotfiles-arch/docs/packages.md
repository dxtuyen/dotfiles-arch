# Cài AUR và gói local

Đây là phần tiếp theo của [bước cài gói](installation.md#8-cài-gói):
`pkglist.txt` và `packages/optional.txt` được cài bằng `pacman`; trang này
hướng dẫn các gói AUR và PKGBUILD local. Thực hiện bằng tài khoản thường.

## 1. Cài Paru và các gói AUR

Đọc [PKGBUILD](https://wiki.archlinux.org/title/PKGBUILD), `.SRCINFO` và các file
recipe trước khi build. Trên máy mới, cài công cụ build và bootstrap `paru-bin`
như user thường:

```bash
sudo pacman -S --needed base-devel git
git clone https://aur.archlinux.org/paru-bin.git /tmp/paru-bin
cd /tmp/paru-bin
less PKGBUILD .SRCINFO
makepkg --syncdeps --install
cd "$HOME/dotfiles-arch"
```

Để sau này chỉ cần gõ `paru` mà vẫn dò commit mới của gói `-git`, mở cấu hình
Paru một lần bằng `sudoedit /etc/paru.conf` và bật dòng `Devel`. Nếu chưa bật
mục này, dùng `paru -Syu --devel --review` khi cập nhật.

Danh sách `packages/aur.txt` là các gói AUR cho bộ desktop. Chạy script để cài
các gói chưa có trong một giao dịch; Paru sẽ xử lý dependency và cho bạn xem
lại recipe trước khi xác nhận. Script không cập nhật gói đã cài; cập nhật AUR
theo [quy trình bảo trì](maintenance.md):

```bash
cd "$HOME/dotfiles-arch"
./install-aur.sh
```

Script bỏ qua dòng trống, chú thích và các gói đã cài. Nếu chỉ muốn một vài
gói, chạy `paru -S --needed TÊN_GÓI` cho từng gói. TickTick có tên gói AUR là
`ticktick`. Stage system cần unit Lotus do `fcitx5-lotus-bin` cung cấp.

## 2. Cài theme GTK local

PKGBUILD local cũng cần được đọc trước khi build:

```bash
cd "$HOME/dotfiles-arch/packages/local/gruvbox-gtk-theme"
less PKGBUILD
makepkg --syncdeps --install
```
