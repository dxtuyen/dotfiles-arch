# Tổ chức repo

Bare Git đặt worktree ở `$HOME`, metadata ở `~/.dotfiles.git`. File cấu hình
được Git theo dõi nằm ngay tại đường dẫn ứng dụng sử dụng; không có symlink farm,
manifest hay bộ cài home.

## Đường dẫn

| Nội dung | Đường dẫn đang dùng |
| --- | --- |
| Cấu hình ứng dụng | `~/.config/APP/` |
| Lệnh người dùng | `~/.local/bin/` |
| Helper dùng chung | `~/.local/lib/dotfiles/` |
| Dữ liệu/theme | `~/.local/share/` |
| Shell | `~/.bashrc`, `~/.bash_profile`, `~/.profile` |
| User units | `~/.config/systemd/user/` |
| Cấu hình hệ thống | `~/dotfiles-arch/system/`, chép thủ công vào `/etc` |
| Package lists và hướng dẫn | `~/dotfiles-arch/` |

Sway, Waybar, Foot và popup helpers nằm ở đường dẫn chạy thật trong home. Sửa
trực tiếp rồi xem `dotfiles diff`. Cấu hình Fcitx cũng được Git theo dõi như file
thường; nếu GUI sửa chúng, thay đổi sẽ hiện trong `dotfiles status`.

## Hệ thống và package

`pkglist.txt` là danh sách gói kho chính thức cho bộ desktop mặc định;
`packages/optional.txt` chỉ chứa gói máy ảo. AUR và PKGBUILD local được
xử lý riêng bằng công cụ upstream; repo không viết package resolver.

File trong `system/` không được bare Git tự chép vào `/etc`. `setup-system.sh`
là bước root riêng, chép file và enable dịch vụ theo stage `system` hoặc
`laptop`. Stage `system` dùng NetworkManager cho Wi-Fi/Ethernet và
`systemd-resolved` cho DNS. Đọc script và file đích trước khi chạy.

Không có `tools/`, test harness, manifest, transaction backup hay restore. Git
giữ lịch sử các file đã track; dữ liệu ứng dụng ngoài repo cần sao lưu riêng.
