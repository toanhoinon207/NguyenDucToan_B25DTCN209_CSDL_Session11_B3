-- Input: p_total_cost (tổng chi phí), p_patient_type (loại bệnh nhân: BHYT, VIP, THUONG)
-- Output: p_final_amount (số tiền phải thu), p_message (thông báo)
-- Tham số: IN(nhận dữ liệu), OUT(trả kết quả)
use rikkeiclinicdb;

delimiter //
create procedure calculate_payment(
    in p_total_cost decimal(15,2),
    IN p_patient_type varchar(20),
    out p_final_amount decimal(15,2),
    out p_message varchar(255)
)
BEGIN
    if p_total_cost < 0 then
        set p_final_amount = 0;
        set p_message = 'Lỗi: Chi phí không hợp lệ';
    else
        case 
            when p_patient_type = 'BHYT' then
					set p_final_amount = p_total_cost * 0.2;
			when p_patient_type = 'VIP' then
                set p_final_amount = p_total_cost * 0.9;
            else
                set p_final_amount = p_total_cost;
        end case;
        set p_message = 'Đã tính toán xong';
    end if;
end //
delimiter ;

set @amount = 0;
set @message = '';

call calculate_payment(1000000, 'BHYT', @amount, @message);

call calculate_payment(1000000, 'VIP', @amount, @message);

call calculate_payment(1000000, 'THUONG', @amount, @message);

call calculate_payment(-50000, 'VIP', @amount, @message);

select @amount, @message;