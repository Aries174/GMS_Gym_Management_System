<project_context>

<personas>
### 1. Gym Owner / Director (Sponsor / Decider)
- **Quyền hạn / Mức độ quan tâm**: Cao / Cao
- **Mục tiêu & Kỳ vọng**: Chặn đứng tình trạng rò rỉ doanh thu từ việc truy cập trái phép (tập "chui" với thẻ hết hạn). Đồng thời, kỳ vọng gia tăng tỷ lệ tái tục (Retention Rate) lên 20%.
- **Chiến lược tiếp cận**: Cung cấp Dashboard quản trị trực quan, cập nhật thời gian thực về tình trạng đăng ký gói tập PT, số lượng Hội viên Active và danh sách thẻ sắp đáo hạn cần gia hạn.

### 2. Front-Desk Receptionist (Lễ tân - Key User)
- **Quyền hạn / Mức độ quan tâm**: Trung bình / Cao
- **Mục tiêu & Kỳ vọng**: Cần một công cụ Check-in siêu tốc độ (dưới 1 giây qua thao tác quét Virtual Barcode hoặc nhập SĐT) để giải phóng điểm nghẽn vật lý ở cửa ra vào.
- **Chiến lược tiếp cận**: Thiết kế UI/UX trên màn hình Check-in phải trả về tín hiệu nhị phân nhận diện lập tức (Màu Xanh lá = Kích hoạt / Màu Đỏ = Quá hạn), giảm thiểu tối đa quy trình check chéo thủ công.

### 3. Personal Trainers - PT (Huấn luyện viên Cá nhân - Key User)
- **Quyền hạn / Mức độ quan tâm**: Cao / Trung bình
- **Mục tiêu & Kỳ vọng**: Cần ứng dụng Mobile-web cực nhẹ và mượt để ghi nhận trừ buổi tập nhanh gọn ngay sau ca dạy, thay thế hoàn toàn thẻ tích điểm bằng giấy dễ thất lạc.
- **Chiến lược tiếp cận**: Tối giản hóa quy trình "Log Session" trên màn hình di động nhằm dẹp bỏ các tranh chấp cấn trừ buổi dạy, bảo vệ thu nhập và hoa hồng cho PT.

### 4. Gym Members / Clients (Hội viên - External User)
- **Quyền hạn / Mức độ quan tâm**: Thấp / Cao
- **Mục tiêu & Kỳ vọng**: Yêu cầu tính minh bạch cao, đối soát rõ ràng và không muốn các mâu thuẫn tranh cãi xoay quanh các gói dịch vụ PT giá trị cao (High-ticket).
- **Chiến lược tiếp cận**: Tích hợp các Trigger tự động cập nhật số dư Ledger và gửi phản hồi thông báo (Zalo ZNS/SMS) vào thiết bị của họ ngay khi bị trừ buổi.
</personas>

<vision_and_scopes>
### Tầm nhìn Dự án (Vision)
Hệ thống Quản trị Phòng tập (GMS) được định hình là "Người gác cổng kỹ thuật số" (Digital Gatekeeper) thiết quân luật. Sứ mệnh hệ thống là gắn kết chặt chẽ sự tương quan giữa năng lực đáp ứng cơ sở vật chất và dòng tiền doanh thu thành công. Dự án kiên quyết kiến trúc cơ sở chống thất thoát nguồn thu và minh bạch hóa dữ liệu đối soát buổi tập với các gói dịch vụ cao cấp mà KHÔNG đòi hỏi sự đầu tư phần cứng sinh trắc học tốn kém (CapEx).

### Mục tiêu Kinh doanh (Phase 1 MVP)
1. **Số hóa quy trình Xác thực truy cập (Access Compliance)**: Loại bỏ triệt để (100%) các lỗi truy cập trái phép bằng nền tảng Check-in điện tử nhận diện nhanh dưới 1s.
2. **Thuật toán Đối soát buổi tập PT (Session Reconciliation)**: 100% tính toàn vẹn dữ liệu truy vết thao tác " trừ buổi " cho các HLV đi kèm thông báo đối chứng bất biến tới Khách hàng.
3. **Chuỗi Kích hoạt Tái tục chủ động (Renewal Pipeline)**: Tăng 20% khả năng giữ chân khách hàng với tính toán cắm cờ tự động (Visual Flagging) đối với khách hàng chuẩn bị hết hạn gói trước chu kỳ vàng 7 ngày.

### Phạm vi Dự án (Scopes)
- **Nằm trong phạm vi (In-scope / MVP Phase 1)**:
  - Cổng Check-In Web-based UI tốc độ cao nhị phân (Xanh/Đỏ) không kết hợp cổng từ vật lý.
  - Phân hệ Dashboard (Bảng điều khiển Hành động) cảnh báo Hội viên đáo hạn trong 7 ngày tới.
  - Module tích hợp tìm SĐT hoặc quét Virtual Barcode (Mã vạch ảo).
  - Phân hệ Cấn trừ gói tập PT (PT Session Reconciliation) trên giao diện Mobile cho HLV.
- **Ngoài phạm vi (Out-of-scope trong giai đoạn MVP)**:
  - Đầu tư mua sắm và kết nối Cổng từ API/Cửa tự động (Automatic Turnstiles/Hardware).
  - Module in phát hành thẻ VIP vật lý tích hợp chip (Hard/RFID cards).
  - Đầu tư vào UI/Tính năng Gamification (Trò chơi hóa động lực rèn luyện) hoặc lên giáo án dinh dưỡng phức tạp.
</vision_and_scopes>

<glossary>
### Từ vựng thuật ngữ & Viết tắt
- **GMS (Gym Management System)**: Hệ thống Quản trị Phòng tập. Tên cốt lõi của giải pháp.
- **MVP (Minimum Viable Product)**: Sản phẩm khả dụng bước đầu, thu hẹp tính năng chỉ xoay quanh giải quyết các bottlenecks trọng yếu thay vì dàn trải chi phí.
- **Retention Rate (Tỷ lệ duy trì)**: Tỷ lệ khách hàng quyết định gia hạn làm hội viên (Renewal) thay vì bỏ tập hay chuyển qua hệ thống cạnh tranh.
- **PT Session Reconciliation**: Cơ chế đối soát rạch ròi, minh bạch vòng lặp ghi nhận tiêu hao khi sử dụng Gói tập Huấn luyện viên Cá nhân nhằm bảo vệ lòng tin Khách hàng.
- **Virtual Barcode (Mã vạch ảo)**: Khóa định danh trên điện thoại hội viên dùng thay mặt thẻ vật lý tại bước Check-in vào cơ sở.
- **EOM (End-of-Month) Audits**: Quy trình rà soát hồi tố kinh điển vào cuối tháng, thường gây thụ động, làm vuột mất cơ hội chốt Sale tái tục với lượng lớn Hội viên.
- **CapEx (Capital Expenditure)**: Chi phí đầu tư tài sản cố định. Định kiến trúc của MVP này là né tránh CapEx (Không sử dụng phần cứng cửa/chấm công sinh trắc học v.v).
</glossary>

<output_rules>
### Nguyên tắc Đầu ra (Dành cho AI / Lập trình viên)
1. **Thiết kế UI ưu tiên quy tắc Nhị phân tốc độ cao**: Bất dập giao diện Check-in nào cũng phải loại bỏ tối đa thao tác trượt, chuyển trang. Yêu cầu phản hồi tức thời dưới 1 giây qua việc hiển thị mảng khối Xanh lá (Pass) hoặc Đỏ (Denied).
2. **Tránh tuyệt đối phụ thuộc vào Phần cứng (Hardware/CapEx)**: Khi tạo cấu trúc dự án hoặc đề xuất giải pháp, không kiến trúc code cho nhận diện khuôn mặt sinh trắc, kết nối máy quét mã cứng cổng từ, v.v., bám sát triết lý Software-verified (Quét bằng điện thoại ảo).
3. **Data Integrity qua cơ chế Immutable Ledger (Dữ liệu không thể thay đổi)**: Logic cấn trừ buổi PT bắt buộc phải bắn Event gọi Trigger API Notification tự động đến người dùng, và khi record đã lưu thì không được phép xóa sửa ngầm để cam kết tính "Irrefutable" (không chối cãi).
4. **Logic giao diện Ưu tiên Cảnh báo (Dashboard Alerts)**: Admin Dashboard mặc định phải phân bổ không gian Layout chính giữa màn hình (hoặc Spotlight) để list ra những khách hàng rơi vào Rule 7-day trước khi đáo hạn, thúc đẩy tác phong Sales Chủ động.
5. **No Gamification Elements (Loại bỏ thành phần dư thừa)**: Tuyệt đối không tạo Component code cho bảng xếp hạng (Leaderboards), phần thưởng số ảo (Badges), hay hệ thống quản lý các mục tiêu calos/dinh dưỡng phức tạp ở Phase 1 MVP.
</output_rules>

</project_context>
