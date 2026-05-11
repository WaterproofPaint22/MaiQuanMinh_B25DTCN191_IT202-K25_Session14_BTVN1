1. Lệnh tái hiện lỗi:

call PayHospitalFee(1, 100000);
select balance from Wallets where patient_id = 1;
select total_due from Patient_Invoices where patient_id = 1;

2. Giải thích nguyên nhân lỗi: Sự cố "tiền đã trừ nhưng nợ không giảm" vi phạm trực tiếp tính nguyên tử (atomicity). Nguyên tắc này bắt buộc một giao dịch phải là một khối thống nhất: hoặc thực hiện trọn vẹn toàn bộ các lệnh, hoặc không thực hiện gì cả. Việc hệ thống lưu lại kết quả của lệnh 1 nhưng bỏ sót lệnh 2 đã tạo ra trạng thái cập nhật dữ liệu nửa vời, phá vỡ hoàn toàn tính nguyên tử.