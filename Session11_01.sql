create table flights (
	flight_id serial primary key,
	flight_name varchar(100),
	available_seats int
);

create table bookings (
	booking_id serial primary key,
	flight_id int references flights(flight_id),
	customer_name varchar(100)
);

insert into flights (flight_name, available_seats) values
('VN123', 3), ('VN456', 2);

-- Tạo Transaction đặt vé thành công
create or replace procedure order_ticket_flight(
	p_flight_id int,
	p_customer_name varchar(100)
)
language plpgsql
as $$
begin
	update flights set available_seats = available_seats - 1 where flight_id = p_flight_id;
	insert into bookings (flight_id, customer_name) values
	(p_flight_id, p_customer_name);

	exception
		when others then
			rollback;
		raise exception 'Có lỗi xảy ra!';
end;
$$;

call order_ticket_flight(1, 'Nguyen Van A');
call order_ticket_flight(3, 'Nguyen Van C');
select * from bookings;