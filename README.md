# VCam System Tweak (Camera Ảo Toàn Hệ Thống cho iOS)

Dự án Theos/Logos thay thế trực tiếp luồng camera (`AVCaptureVideoDataOutput`, `AVCaptureVideoPreviewLayer`, `AVCapturePhoto`) trên toàn bộ hệ thống iOS.

## Tính năng chính
- **Áp dụng toàn hệ thống:** Hoạt động trên ứng dụng Camera mặc định và các ứng dụng bên thứ 3.
- **Tùy chỉnh ngay trong Cài đặt (Settings → VCam System):**
  - Bật/tắt nhanh không cần Respring.
  - Chọn Video (`.mp4`, `.mov`) hoặc Ảnh (`.jpg`, `.png`) trực tiếp từ Thư viện Ảnh iPhone.
  - Chọn áp dụng cho Camera trước, Camera sau, hoặc cả hai.
  - Chỉnh Xoay (0°/90°/180°/270°), Lật ngang (Mirror X), Lật dọc (Mirror Y), Phủ kín / Vừa khung (Aspect Fill / Fit), Tự động lặp video.
- **Tự đồng bộ quyền Sandbox:** File video/ảnh được tự động lưu vào thư mục dùng chung (`Application Support/VCam`) với quyền đọc `0644` giúp hạn chế lỗi màn hình đen trên các app tải từ App Store.

---

## Cách tự biên dịch ra file `.deb` trên GitHub (KHÔNG cần máy Mac)

1. Giải nén file `VCamSystemTweak.zip`.
2. Tạo một Repository mới trên [GitHub](https://github.com/new) (để chế độ **Public** để chạy GitHub Actions macOS miễn phí).
3. Tải toàn bộ các file và thư mục bên trong `VCamSystemTweak` (bao gồm cả thư mục ẩn `.github/workflows/build.yml`) lên repository đó.
4. Vào tab **Actions** trên GitHub → chọn workflow **Build VCam System Tweak (.deb & .dylib)** → bấm **Run workflow**.
5. Chờ khoảng 2–3 phút để GitHub build xong, sau đó tải gói **VCamSystem-Build-Artifacts** ở mục **Artifacts**:
   - `rootless/*.deb`: Dành cho **Dopamine / palera1n Rootless** (iOS 15–16+).
   - `rootful/*.deb`: Dành cho **unc0ver / checkra1n / palera1n Rootful**.
   - Nếu máy dùng **RootHide**: Dùng app **RootHide Patcher** trên iPhone để convert file `rootless/*.deb` trước khi cài.
   - `*.dylib`: File thư viện rời nếu muốn inject vào từng file `.ipa` riêng lẻ (qua ESign / Feather / Sideloadly).

---

## Cài đặt trên iPhone đã Jailbreak

1. Mở file `.deb` tương ứng trên iPhone → chọn **Chia sẻ (Share)** → mở bằng **Sileo** hoặc **Zebra** → cài đặt → **Respring**.
2. Vào **Cài đặt (Settings)** của iPhone → kéo xuống mục **VCam System**.
3. Nhấn **Chọn Video / Ảnh từ Thư viện** → chọn video nguồn → bật công tắc **Bật Camera Ảo Toàn Hệ Thống**.
4. Mở ứng dụng **Camera** (hoặc app cần dùng) để kiểm tra.
