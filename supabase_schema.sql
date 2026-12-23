-- ============================================================
-- SCHEMA DATABASE CHO READFLUENT — chạy TOÀN BỘ file này 1 lần trong
-- Supabase Dashboard > SQL Editor > New query > dán vào > Run.
-- Chỉ cần 1 bảng duy nhất: mỗi user có đúng 1 dòng, lưu TOÀN BỘ tiến độ
-- học (trạng thái chính + Lộ trình 6 giai đoạn + Lộ trình theo ngày) dưới
-- dạng JSON — đơn giản, dễ mở rộng sau này (thêm cột mới không phá dữ
-- liệu cũ), không cần chuẩn hoá nhiều bảng vì đây chỉ là tiến độ cá nhân.
-- ============================================================

create table if not exists public.user_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

-- Bật Row Level Security — BẮT BUỘC, nếu không bật thì BẤT KỲ AI có anon
-- key (vốn công khai trong code JS) cũng đọc/sửa được dữ liệu của MỌI
-- user khác. Bật RLS xong, các policy dưới đây đảm bảo mỗi user CHỈ
-- đọc/ghi được ĐÚNG dòng của chính mình (so khớp qua auth.uid()).
alter table public.user_data enable row level security;

create policy "user doc chinh minh"
  on public.user_data for select
  using (auth.uid() = user_id);

create policy "user ghi chinh minh"
  on public.user_data for insert
  with check (auth.uid() = user_id);

create policy "user sua chinh minh"
  on public.user_data for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

create policy "user xoa chinh minh"
  on public.user_data for delete
  using (auth.uid() = user_id);

-- Tự động cập nhật updated_at mỗi lần ghi, không cần app tự set.
create or replace function public.set_updated_at()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

drop trigger if exists trg_user_data_updated_at on public.user_data;
create trigger trg_user_data_updated_at
  before update on public.user_data
  for each row execute function public.set_updated_at();

-- ============================================================
-- GHI CHÚ MỞ RỘNG SAU NÀY (không cần làm ngay):
-- - Nếu sau này cần truy vấn/so sánh tiến độ giữa nhiều user (vd bảng
--   xếp hạng), nên tách riêng các trường hay truy vấn ra cột thật thay
--   vì để trong JSONB (JSONB tiện cho lưu nhanh nhưng truy vấn/lọc/sắp
--   xếp theo giá trị bên trong sẽ chậm hơn cột thật có index).
-- - Có thể thêm bảng "profiles" riêng (display_name, created_at...) nếu
--   cần hiển thị thông tin công khai của user (vd trong bảng xếp hạng)
--   mà không muốn lộ toàn bộ nội dung "data" của họ.
-- ============================================================
