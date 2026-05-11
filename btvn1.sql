-- Sửa chữa mã nguồn:
drop procedure if exists PayHospitalFee;

delimiter //

create procedure PayHospitalFee(in p_patient_id int, in p_amount decimal(18,2))
begin
    declare exit handler for sqlexception
    begin
        rollback;
        resignal;
    end;

    start transaction;

        update Wallets 
        set balance = balance - p_amount 
        where patient_id = p_patient_id;

        signal sqlstate '45000' 
        set message_text = 'Lỗi: Hệ thống gặp sự cố mạng đột ngột!';

        update Patient_Invoices 
        set total_due = total_due - p_amount 
        where patient_id = p_patient_id;

    commit;
end //

delimiter ;