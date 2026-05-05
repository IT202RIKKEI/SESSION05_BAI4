USE SESSION05;

SELECT * FROM orders
WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE' ,'BOM_HANG');


-- SO SÁNH GIẢI PHÁP 1
-- CHƯƠNG TRÌNH DÀI LẶP LẠI CÚ PHÁP OR, DÀI DÒNG KHÓ MỞ RỘNG, CODE DÀI => CHƯƠNG TRÌNH CHẠY LÂU HƠN 
-- SQL Engine phải duyệt qua từng điều kiện đơn lẻ một cách tuần tự.
-- GIẢI PHÁP 2
-- CHẮC CHÁN NHÌN VÀO RẤT DỄ HIỂU THẬT SỰ CÚ PHÁP NGẮN GỌN, TRÌNH BIÊN DỊCH CỦA SQL CODE CÀNG NGẮN THÌ BIÊN DỊCH CÀNG NHANH DỄ BẢO TRÌ HƠN NỮA
-- SQL tối ưu hóa IN tốt hơn (thường chuyển thành dạng danh sách đã sắp xếp hoặc dùng Index để tìm kiếm nhanh hơn).
-- Xử lý bẫy & Chốt code: * Trả lời câu hỏi: Nếu hệ thống mạng chập chờn gửi xuống một mảng rỗng (không có nguyên nhân nào), bạn sẽ dùng logic code Backend chặn như thế nào để câu lệnh SQL không bị lỗi Syntax?
-- đầu tiên em sẽ block ở database trước là chặn nhập rỗng luôn, bên frontend và bên backend thì e kiểm tra nếu length của mảng là 0 thì em return về []