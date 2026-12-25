# Học Tiếng Đức A1 & A2 — Lộ Trình Tích Hợp

Ứng dụng web tích hợp hai lộ trình tự học tiếng Đức trong cùng một giao diện với thanh chuyển đổi nhanh ở phía trên (hoặc phía dưới trên điện thoại):

- **☀️ Netzwerk neu A2 (Ban ngày · 06:00 – 17:00):** Lộ trình 60 ngày, đủ 12 chương, 72 bài tập ngữ pháp & sửa lỗi, ôn xen kẽ bài cũ, luyện nghe/đọc/viết/nói.
- **🌙 Goethe A1 Ca Tối (Buổi tối · 22:00 – 00:00):** Lộ trình 30 đêm, giao diện tối bảo vệ mắt, 6 chặng tự động luyện đủ 4 kỹ năng Start Deutsch 1.

## Chế độ nhiều tài khoản (Multi-Account)

- **Tài khoản trên thiết bị (hoạt động ngay, không cần server):** Bấm nút hồ sơ ở góc phải thanh điều hướng để tạo, chỉnh sửa (tên, avatar, màu, mục tiêu, mã PIN 4 số tùy chọn), chuyển đổi nhanh hoặc xóa tài khoản. Mỗi người học có tiến độ A1, A2, từ vựng đã thuộc, lịch ôn SRS và bài viết nháp tách riêng hoàn toàn.
- **🏆 Bảng tiến độ:** So sánh % hoàn thành, ngày/đêm đã học và từ vựng đã thuộc giữa các thành viên trên thiết bị.
- **🌐 Đăng nhập Online đa thiết bị (Supabase):** Đã kết nối sẵn project Supabase của gia đình (bảng `public.study_profiles` kèm Row Level Security lưu tại [supabase/migrations/20261225044915_create_study_profiles.sql](./supabase/migrations/20261225044915_create_study_profiles.sql)). Chỉ cần nhập **tên đăng nhập** (không cần Gmail) + **mật khẩu** ở tab **Online** để đồng bộ tiến độ A1 & A2 giữa điện thoại, iPad và máy tính. *(Nhớ tắt **Confirm email** trong Supabase Dashboard → Authentication → Sign In / Providers → Email để đăng ký xong dùng ngay.)*

## Tính năng lưu dữ liệu

- **Tự động lưu (`localStorage`):** Tiến độ của tài khoản đầu tiên giữ nguyên ở key cũ (`netzwerk_neu_a2_state_v1`, `goethe_a1_night_state_v1`) để không mất dữ liệu đã học; các tài khoản mới được lưu tách riêng theo ID.
- **Sao lưu & Đồng bộ (`☁️ Dữ liệu`):** Hỗ trợ đồng bộ GitHub Gist riêng tư theo từng tài khoản, xuất/khôi phục file `.json` cho **1 hồ sơ** hoặc **tất cả tài khoản**.

## Cách bật GitHub Pages

1. Đẩy mã nguồn lên repository GitHub của bạn.
2. Vào **Settings → Pages**.
3. Ở mục **Build and deployment → Branch**, chọn nhánh `main`, thư mục `/ (root)` rồi bấm **Save**.
4. Sau 1–2 phút, mở link `https://<ten-github>.github.io/<ten-repo>/` trên điện thoại và chọn **Thêm vào màn hình chính** để dùng như ứng dụng.
