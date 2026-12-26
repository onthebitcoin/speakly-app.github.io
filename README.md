# ReadFluent (SpeaklyApp) — Luyện đọc, phát âm & nghe tiếng Anh miễn phí

[![Live Demo](https://img.shields.io/badge/Demo%20trực%20tiếp-speakly--app.github.io-4f46e5?style=for-the-badge)](https://speakly-app.github.io/)
![No install](https://img.shields.io/badge/cài%20đặt-không%20cần-brightgreen)
![Free](https://img.shields.io/badge/giá-miễn%20phí-brightgreen)
![Single file](https://img.shields.io/badge/kiến%20trúc-1%20file%20HTML-blue)

**👉 Dùng thử ngay, không cần đăng ký, không cần cài gì: https://speakly-app.github.io/**

Công cụ luyện đọc, phát âm và nghe tiếng Anh **miễn phí**, chạy thẳng trên
trình duyệt — không cần cài đặt, không cần tài khoản, không cần server. Mỗi
từ tiếng Anh hiện sẵn **phiên âm IPA + nghĩa tiếng Việt** ngay bên dưới, đọc
to kiểu karaoke (highlight đúng từ đang đọc), luyện **Shadowing** (nói đuổi
có chấm điểm), luyện **nghe chép chính tả** (dictation), luyện **17 cặp âm
khó** người Việt hay nhầm khi nói tiếng Anh (th/s, r/l, v/w...), học từ vựng
theo 38+ chủ đề, và trò chơi phản xạ từ vựng. Phù hợp cho người Việt tự học
tiếng Anh ở mọi trình độ, từ mất gốc đến nâng cao phát âm.

Nếu bạn đang tìm công cụ luyện phát âm tiếng Anh online miễn phí, công cụ
luyện nghe tiếng Anh, hoặc cách luyện Shadowing tiếng Anh tại nhà — đây là
app dành cho bạn, dùng ngay trên trình duyệt, không cần tải app.

## Chạy thử

Chỉ cần mở file `index.html` bằng trình duyệt (Chrome/Edge khuyến nghị, vì
dùng Web Speech API để đọc văn bản). Có thể mở trực tiếp qua `file://`
(double‑click) hoặc truy cập bản đã deploy ở GitHub Pages phía trên.

## Tính năng chính

Đọc & nghe:
- Dán văn bản tiếng Anh bất kỳ (hoặc nhập link, app tự lấy nội dung chính qua
  r.jina.ai) → tự tách câu/từ, hiện IPA + nghĩa tiếng Việt xếp chồng dưới mỗi
  từ (Anh → IPA → Việt).
- Đọc to bằng Web Speech API của trình duyệt, highlight đúng từ đang đọc.
- Đọc toàn bộ / đọc từ 1 câu bất kỳ / lặp lại 1 câu / lặp lại toàn bộ văn bản
  liên tục — có thể bật lặp lại ngay giữa lúc đang đọc mà không bị ngắt về
  đầu.
- "Nghe trước khi xem chữ": tuỳ chọn làm mờ hẳn văn bản cho đến khi nghe xong
  rồi mới bấm hiện chữ ra — luyện nghe hiểu thật sự, không bị "nhìn trước".
- Chế độ Tập trung (toàn màn hình): câu đang đọc tự phóng to + căn giữa màn
  hình, các câu khác mờ đi — có thể tắt riêng hiệu ứng zoom này nếu không
  thích, không cần thoát hẳn chế độ toàn màn hình.
- Tra IPA/nghĩa tiếng Việt OFFLINE trước (từ 2 file dữ liệu cục bộ), chỉ gọi
  API dự phòng khi từ không có trong từ điển offline.
- Ẩn/hiện riêng dòng tiếng Anh / IPA / nghĩa Việt, đổi cỡ chữ, đổi tốc độ đọc,
  đổi giọng đọc, đổi theme màu, chế độ sáng/tối, lưu trạng thái vào
  localStorage.
- Copy / tải .txt / in văn bản đã xử lý.

Luyện nói & nghe chép chính tả:
- Shadowing (nói đuổi): ghi âm theo câu, chấm điểm độ giống so với câu gốc,
  chỉ rõ từ nào phát âm chưa chuẩn.
- Luyện nghe chép chính tả (Dictation): nghe câu rồi gõ lại, chấm điểm % đúng,
  gạch chân từ sai, bấm nghe lại riêng từng từ hoặc xem đáp án.
- Luyện âm khó (Minimal Pairs): 17 cặp âm người Việt hay nhầm (th/s, r/l,
  v/w...), nghe mẫu + ghi âm + chấm điểm xem giống âm nào hơn, có hướng dẫn
  phát âm bài bản (vị trí lưỡi/môi, mẹo phân biệt).
- Nói tự do: chọn 1 trong 10 chủ đề đời thường (giới thiệu bản thân, sở
  thích, gia đình...), đọc câu hỏi gợi ý bằng tiếng Việt rồi tự do trả lời
  bằng tiếng Anh theo ý mình, ghi âm và nghe lại để tự đánh giá — không
  chấm điểm đúng/sai vì đây là câu trả lời mở.

Học từ vựng & kiểm tra:
- Học từ theo 38+ nhóm chủ đề (màu sắc, ngày trong tuần, cảm xúc, nghề
  nghiệp, phương tiện...), có IPA + nghĩa + phát âm mẫu từng từ.
- Câu hỏi hiểu bài (quiz) cho hơn 2/3 số bài mẫu — kiểm tra đọc hiểu sau khi
  đọc xong 1 bài.
- Hơn 960 bài đọc mẫu dựng sẵn, chia theo 3 mức độ (Dễ/Trung bình/Khó) và
  hơn 20 chủ đề: đời sống, công nghệ & IT, bảo mật, y tế, giáo dục, tài
  chính, pháp lý, du lịch, xây dựng, bán lẻ, truyền thông, nông nghiệp,
  vận tải, thể thao, nghệ thuật & âm nhạc, khoa học & thiên nhiên, lịch sử
  & văn hoá... — không cần tự tìm bài, chọn chủ đề là có ngay bài phù hợp
  trình độ để luyện.
- Trò chơi Phản xạ nhanh: 3 chế độ "Đọc & đoán nghĩa" / "Nghe & đoán từ" /
  "Nghe & đoán nghĩa", tính giờ, chấm điểm, lưu điểm cao nhất riêng theo
  từng chế độ.

Theo dõi tiến độ & hướng dẫn:
- Study streak (chuỗi ngày học liên tục), bảng Tiến độ học tập tổng hợp.
- Lưu câu yêu thích để ôn lại sau.
- Hướng dẫn sử dụng chi tiết + Lộ trình học cá nhân hoá theo trình độ và chủ
  đề yêu thích (tạo lộ trình nhiều ngày với các bước hành động cụ thể, dùng
  đúng tính năng có sẵn trong app).
- Tour hướng dẫn từng bước cho người dùng mới, xem lại được bất cứ lúc nào.

## Cấu trúc file

```
index.html     # toàn bộ app (HTML + CSS + JS trong 1 file) — tên index.html
               # BẮT BUỘC để GitHub Pages tự serve ở domain gốc, không bị
               # Jekyll thay bằng trang mặc định dựng từ README.
ipa-data.js    # từ điển IPA offline (~125,000 từ, nguồn CMU Pronouncing
               # Dictionary — public domain)
vi-data.js     # từ điển Anh-Việt offline (~23,000 từ, nguồn @langle/en-vi,
               # CC BY-SA 4.0)
.nojekyll      # tắt hẳn Jekyll build của GitHub Pages — phục vụ nguyên file
               # tĩnh, tránh GitHub tự xử lý/ghi đè nội dung.
```

Cả 3 file HTML/JS phải nằm CÙNG 1 thư mục — `index.html` nạp 2 file dữ liệu
qua `<script src="...">` (không phải `fetch()`), nên vẫn chạy được khi mở
trực tiếp bằng `file://`, không cần server, không bị chặn bởi CORS.

## Công nghệ

Một file HTML duy nhất, không cần build. Dùng CDN cho: Tailwind CSS (Play
CDN), Google Fonts (Inter), Lucide Icons. Muốn chạy hoàn toàn offline thì tải
3 tài nguyên CDN đó về máy và đổi link trong phần `<head>`.

## Tác giả & Ủng hộ

Được làm bởi **Thanh Nguyen** · Liên hệ: 0862 783 998

Thấy app hữu ích? Mời mình 1 ly cà phê ☕ — Techcombank **7874687979**
(Nguyen Ngoc Thanh). Hoàn toàn tự nguyện, không bắt buộc để dùng app — mọi
tính năng vẫn miễn phí và dùng được bình thường.
