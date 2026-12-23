# Chọn cấu hình theo máy

[Hướng dẫn cài đặt](installation.md) dùng laptop Intel với Wi-Fi và swap đĩa. Trước khi áp dụng cho máy khác, kiểm tra ba chỗ phụ thuộc phần cứng.

| Thành phần | Điều cần chọn |
| --- | --- |
| CPU và GPU | Chọn microcode theo CPU. Điều chỉnh gói video trong `pkglist.txt` và module GPU của initramfs theo card thực tế. Ví dụ `i915` dành cho laptop Intel tham chiếu. |
| Mạng | File `20-wifi.network` chỉ khớp Wi-Fi station. Với PC dùng Ethernet, tạo file `.network` khớp card có dây và bật DHCP trước lần boot đầu. |
| Ngủ và pin | PC chỉ cần stage `system`. Laptop muốn áp ngưỡng sạc, xử lý nắp và pin yếu thì thử hibernate và khôi phục phiên thành công trước khi chạy stage `laptop`. |

Stage laptop chép policy vào hệ thống và enable `battery-threshold.service` cho lần boot sau. Phân vùng swap và cấu hình resume thuộc các bước cài Arch. Cài lại stage chung trên máy có policy laptop sẽ giữ các file policy đã cài.

## Thêm một PC

Giữ một bộ dotfiles chung. Khi cài PC, clone bare repo như hướng dẫn cài đặt,
rồi chọn lại các phần phụ thuộc máy trước khi chạy script:

1. `pkglist.txt` hiện là danh sách mặc định cho laptop Intel. Khi dùng chung
   dotfiles cho nhiều máy, đừng sửa danh sách chung chỉ để hợp một PC: chọn
   microcode và gói video đúng máy lúc cài. Ví dụ máy AMD dùng `amd-ucode` thay
   `intel-ucode`; chọn driver Vulkan và video decode theo GPU. Nếu thường xuyên
   cài nhiều máy, tách danh sách gói phần cứng theo máy.
2. Trong boot entry, dùng UUID root và swap của PC. Đổi hoặc bỏ `i915` trong
   `MODULES` theo GPU; chỉ giữ `resume=UUID=...` nếu đã cấu hình swap để hibernate.
   Bỏ `mem_sleep_default=deep` nếu máy không cần tham số đó.
3. Chọn cấu hình mạng: `20-wifi.network` hiện tại dành cho Wi-Fi. Với Ethernet,
   tạo file `.network` khớp card có dây và xác nhận DHCP hoạt động.
4. Chạy `sudo ./setup-system.sh system "$USER"`. Bỏ qua stage `laptop`; chỉ cài
   `packages/optional.txt` nếu PC cần máy ảo.
5. Sau khi đăng nhập Sway, chỉnh output/scaling trong cấu hình Sway nếu cần.
   Gỡ module pin khỏi Waybar nếu thanh trạng thái không phù hợp với PC.

Các cấu hình shell, ứng dụng và phím tắt có thể dùng nguyên trạng. Tách profile
theo máy chỉ đáng làm khi có nhiều máy và cùng một khác biệt phần cứng lặp lại;
trước đó, chỉnh các mục riêng của PC trong lúc cài là ít lớp quản lý hơn.
