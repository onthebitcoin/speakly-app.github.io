# Hướng dẫn thiết lập Đăng nhập + Database cho ReadFluent

App hiện tại (`index.html`) vẫn chạy HOÀN TOÀN không cần các bước dưới
đây — đăng nhập chỉ là tính năng TUỲ CHỌN để đồng bộ tiến độ học giữa
nhiều thiết bị. Chưa làm các bước này thì nút "Đăng nhập" tự ẩn, mọi thứ
khác chạy bình thường như cũ (lưu localStorage trên từng máy).

Tổng cộng cần làm 3 việc: (1) tạo project Supabase, (2) tạo app OAuth ở
Google + Facebook, (3) dán 2 giá trị vào `index.html`. Làm xong lần đầu
thì không cần động vào nữa.

## Bước 0 — Hiểu nhanh vai trò từng bên

- **Supabase**: nơi lưu tài khoản người dùng (email/mật khẩu, hoặc liên
  kết tài khoản Google/Facebook) + database lưu tiến độ học. Miễn phí ở
  quy mô nhỏ (dưới 50.000 người dùng hoạt động/tháng).
- **Google Cloud Console** / **Meta for Developers**: nơi ĐĂNG KÝ ứng
  dụng của bạn để Google/Facebook CHO PHÉP người dùng đăng nhập vào app
  bằng tài khoản Google/Facebook của họ. Bắt buộc phải có, vì đây là quy
  định bảo mật của Google/Facebook (không ai được mạo danh thay mặt họ).

## Bước 1 — Tạo project Supabase

1. Vào https://supabase.com → **Start your project** → đăng nhập bằng
   tài khoản GitHub của bạn (onthebitcoin).
2. **New project** → đặt tên bất kỳ (vd `speakly-app`) → chọn mật khẩu
   database bất kỳ (lưu lại chỗ nào đó, ít dùng tới) → chọn khu vực gần
   Việt Nam nhất (Singapore) → **Create new project** (chờ ~2 phút).
3. Vào project vừa tạo → menu trái **Project Settings** (icon bánh răng)
   → **API** → copy 2 giá trị:
   - **Project URL** (vd `https://abcdefgh.supabase.co`)
   - **anon public key** (chuỗi dài bắt đầu `eyJ...`) — đây là khoá CÔNG
     KHAI, an toàn để dán vào code, KHÔNG phải mật khẩu.
4. Vào menu trái **SQL Editor** → **New query** → mở file
   `supabase_schema.sql` (cùng thư mục với file hướng dẫn này) → copy
   toàn bộ nội dung → dán vào → bấm **Run**. Xong bước này là có sẵn
   bảng lưu tiến độ học + đã bật bảo mật (RLS).

## Bước 2 — Đăng ký OAuth app với Google

1. Vào https://console.cloud.google.com → tạo project mới (hoặc dùng
   project có sẵn) → đặt tên bất kỳ.
2. Menu trái **APIs & Services** → **OAuth consent screen** → chọn
   **External** → điền tên app ("ReadFluent"), email hỗ trợ (email của
   bạn) → **Save and continue** qua hết các bước còn lại (để mặc định).
3. Menu trái **Credentials** → **Create Credentials** → **OAuth client
   ID** → Application type: **Web application**.
4. Mục **Authorized redirect URIs** → **Add URI** → dán:
   `https://<project-id>.supabase.co/auth/v1/callback`
   (thay `<project-id>` bằng project ID thật của bạn ở Bước 1 — lấy
   nguyên Project URL ở Bước 1.3 rồi thêm `/auth/v1/callback` vào cuối).
5. **Create** → copy **Client ID** và **Client Secret** hiện ra.
6. Quay lại Supabase Dashboard → **Authentication** → **Providers** →
   tìm **Google** → bật lên → dán Client ID + Client Secret vừa copy →
   **Save**.

## Bước 3 — Đăng ký OAuth app với Facebook

1. Vào https://developers.facebook.com/apps → **Create App** → chọn loại
   **Consumer** → đặt tên bất kỳ.
2. Trong app vừa tạo → **Add Product** → tìm **Facebook Login** → **Set
   Up**.
3. Menu trái **Facebook Login** → **Settings** → mục **Valid OAuth
   Redirect URIs** → dán (giống hệt bước Google):
   `https://<project-id>.supabase.co/auth/v1/callback`
4. Menu trái **App Settings → Basic** → copy **App ID** và **App
   Secret**.
5. Quay lại Supabase Dashboard → **Authentication** → **Providers** →
   tìm **Facebook** → bật lên → dán App ID + App Secret → **Save**.
6. Lưu ý: app Facebook mới tạo mặc định ở chế độ "Development" — chỉ tài
   khoản bạn thêm vào mục **Roles → Testers** mới đăng nhập được. Muốn
   mở cho mọi người cần bấm **"Go Live"** trong app Facebook (có thể cần
   Facebook duyệt một số thông tin, nhưng nhanh hơn TikTok nhiều).

## Bước 4 — Dán cấu hình vào code

Mở `index.html`, tìm đoạn (dùng Ctrl+F / Cmd+F tìm "SUPABASE_URL"):

```js
const SUPABASE_URL = "";      // vd: "https://abcdefgh.supabase.co"
const SUPABASE_ANON_KEY = ""; // vd: "eyJhbGciOiJIUzI1NiIs..."
```

Dán 2 giá trị lấy ở Bước 1.3 vào giữa 2 dấu `""`. Lưu file, mở lại
`index.html` trên trình duyệt — nút "Đăng nhập" sẽ xuất hiện ở header,
có đủ nút Google/Facebook + form email/mật khẩu.

## Về TikTok (tạm hoãn)

TikTok Login Kit yêu cầu đăng ký app + Meta xét duyệt (review) khá chặt,
thường vài tuần và không đảm bảo được duyệt cho mục đích "đăng nhập
chung chung" (API này chủ yếu dành cho app đăng/quản lý video). Khuyến
nghị dùng Google + Facebook + email/mật khẩu trước; nếu sau này vẫn
muốn thêm TikTok, Supabase cũng hỗ trợ sẵn provider này (chỉ cần lặp lại
quy trình tương tự Bước 2/3 với TikTok for Developers), không cần sửa
code thêm.

## Kiểm tra sau khi cấu hình xong

1. Mở app, bấm "Đăng nhập" → bấm "Đăng nhập với Google" → chọn tài
   khoản Google → nếu quay lại app thấy avatar ở góc trên phải là OK.
2. Thử trên 2 trình duyệt/máy khác nhau, đăng nhập cùng 1 tài khoản →
   dùng vài tính năng (tick Lộ trình học...) ở máy 1 → đăng nhập ở máy 2
   → tiến độ phải hiện đúng như máy 1 (đồng bộ qua Supabase).

## Cách hoạt động của việc đồng bộ (để hiểu khi debug)

- **Tự động**: mỗi khi người dùng tick xong 1 việc (học xong 1 nhóm từ,
  luyện xong 1 cặp âm, tick xong 1 ngày Lộ trình...) VÀ đang đăng nhập,
  app tự đẩy lên Supabase sau ~1.5 giây (không cần bấm gì thêm). Nút
  "Đồng bộ tiến độ ngay" trong menu tài khoản chỉ là dự phòng khi muốn
  đồng bộ ngay lập tức hoặc kiểm tra kết nối.
- **Khi đăng nhập lần đầu trên 1 máy**: app GỘP (không ghi đè) dữ liệu
  đang có trên máy đó với dữ liệu đã lưu trên server — nếu người dùng
  lỡ học thử vài thứ ở chế độ khách trước khi đăng nhập, tiến độ đó vẫn
  được giữ lại cùng với tiến độ đã đồng bộ từ máy khác.
- **Dữ liệu lưu** (xem `supabase_schema.sql`, bảng `user_data`, cột
  `data` kiểu JSONB): gộp 5 phần — trạng thái chính (văn bản đang đọc,
  cài đặt giọng/tốc độ, hiện/ẩn Anh-IPA-Nghĩa), tiến độ Lộ trình 6 giai
  đoạn, tiến độ Lộ trình theo ngày (trình độ + chủ đề + ngày đã xong),
  tiến độ Học từ cơ bản (nhóm đã học), tiến độ Luyện âm khó (cặp đã
  luyện). Đây chính là thông tin hiện lên trong menu tài khoản khi đăng
  nhập ("Lộ trình: X/Y ngày", "Học từ: X/11 nhóm", "Luyện âm: X/15 cặp").
