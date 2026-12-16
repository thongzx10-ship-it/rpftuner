# Build IPA cho RPF Tuner (py dandan) - chỉ cần iPhone

Không cần Mac, không cần máy tính. GitHub build giúp trên máy Mac của họ.

Cần có: tài khoản GitHub (miễn phí), Safari, và file zip này.

## Bước 0. Giải nén zip trên iPhone
Mở app Tệp (Files), chạm vào `RPFTuner-ipa-project.zip`. iPhone tự giải nén ra một thư mục cùng tên. Trong đó có 5 file cần dùng:
`index.html`, `RPFTunerApp.swift`, `icon.png`, `project.yml`, `HUONG_DAN.md`
(file `build-ipa-yml.txt` chỉ để dự phòng, xem bước 3).

## Bước 1. Tạo kho chứa (repo) trên GitHub
1. Vào github.com bằng Safari, đăng nhập.
2. Bấm dấu **+** (góc trên) > **New repository**.
3. Đặt tên `rpftuner`.
4. Chọn **Public** (khuyên dùng: build trên repo Public miễn phí, không tính phút). Nếu chọn Private thì GitHub tính phút build trên máy Mac, gói miễn phí chỉ đủ khoảng 20 lần build mỗi tháng.
5. Bật **Add a README file**, rồi bấm **Create repository**.

Mẹo: nếu trang GitHub hiện bé quá, bấm **aA** cạnh thanh địa chỉ Safari > **Yêu cầu trang web cho máy tính** (Request Desktop Website).

## Bước 2. Tải 5 file lên
1. Trong repo, bấm **Add file** > **Upload files**.
2. Bấm **choose your files** > **Duyệt** (Browse), vào thư mục vừa giải nén.
3. Bấm **Chọn** (Select) ở góc trên, chạm 5 file ở bước 0, rồi bấm **Mở**.
4. Đợi tải xong, kéo xuống bấm **Commit changes**.

## Bước 3. Tạo file quy trình build (làm sau cùng)
Thư mục ẩn `.github` không hiện trong app Tệp, nên tạo thẳng trên GitHub:
1. **Add file** > **Create new file**.
2. Ở ô tên gõ chính xác: `.github/workflows/build-ipa.yml`
   (gõ dấu `/` thì GitHub tự tạo thư mục; kiểm tra toàn bộ là chữ thường).
3. Dán nội dung quy trình (Claude đã gửi trong tin nhắn; hoặc mở `build-ipa-yml.txt`, chọn tất cả, sao chép).
4. Bấm **Commit changes**. Lưu xong là build tự chạy.

## Bước 4. Theo dõi build
1. Vào tab **Actions**. Nếu GitHub hỏi bật Actions, bấm đồng ý.
2. Chạm vào lần chạy **Build IPA** mới nhất. Vòng tròn vàng là đang chạy, khoảng 5 đến 10 phút.
3. Dấu tích xanh là xong. Dấu X đỏ là lỗi: chạm vào bước bị lỗi, chép đoạn log lỗi gửi lại cho Claude.
4. Không thấy lần chạy nào: chạm **Build IPA** ở cột trái > **Run workflow** > **Run workflow**.

## Bước 5. Tải file IPA về
1. Mở lần chạy có dấu tích xanh, kéo xuống mục **Artifacts**.
2. Chạm **RPFTuner-ipa**, chọn **Tải về** khi Safari hỏi.
3. Mở app Tệp > **Tải về** (Downloads), chạm file zip vừa tải để giải nén. Bên trong là `RPFTuner.ipa`.
(Không thấy Artifacts thì bật **Yêu cầu trang web cho máy tính** như bước 1.)

## Bước 6. Cài vào iPhone
File IPA chưa ký. Cài giống cách bạn đang cài các file IPA chưa ký khác (ví dụ GTAV-unsigned): dùng trình ký trên máy của bạn, hoặc TrollStore nếu máy hỗ trợ. Với Apple ID miễn phí, app hết hạn sau 7 ngày, cần cài lại.

## Dùng app
- Bấm chọn file `.rpf`, chỉnh, rồi bấm **Xuất file .rpf**. Bảng chia sẻ hiện ra, chọn **Lưu vào Tệp**. File lưu ra đã có đúng đuôi `.rpf`.
- Chế độ **Ảnh game** chạy không cần mạng. Chế độ **3D thật** cần internet và WebGL.
- Nút 📷 lưu ảnh cảnh đang xem thành file PNG.

## Cập nhật bản mới
Khi Claude gửi `index.html` mới: vào repo > **Add file** > **Upload files**, tải file `index.html` mới lên (cùng tên thì ghi đè) > **Commit changes**. Build tự chạy lại, rồi làm lại từ bước 5.

## Lỗi thường gặp
- **Không có "Build IPA" trong Actions**: file quy trình sai chỗ hoặc sai tên. Đường dẫn phải đúng `.github/workflows/build-ipa.yml`.
- **Báo `cp: ... No such file`**: thiếu một trong 5 file ở bước 2, tải bổ sung.
- **Lỗi Xcode / xcodegen**: chép log gửi Claude.
- **Artifacts biến mất**: GitHub xoá sau 90 ngày, chạy lại bằng **Run workflow**.
