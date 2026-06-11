create database session11;

create schema btvn01;

set search_path to btvn01;


create table flights
(
    flight_id       serial primary key,
    flight_name     varchar(100),
    available_seats int
);

create table bookings
(
    booking_id    serial primary key,
    flight_id     int references flights (flight_id),
    customer_name varchar(100)
);

insert into flights (flight_name, available_seats)
values ('VN123', 3),
       ('VN456', 2);

--1. Tạo Transaction đặt vé thành công
--a. Bắt đầu transaction bằng BEGIN;
begin;

--b. Giảm số ghế của chuyến bay 'VN123' đi 1
update flights
set available_seats = available_seats - 1
where flight_id = 1;

--c. Thêm bản ghi đặt vé của khách hàng 'Nguyen Van A'
insert into bookings(flight_id, customer_name)
values (1, 'Nguyen Van A');

--d. Kết thúc bằng COMMIT;
commit;

--e. Kiểm tra lại dữ liệu bảng flights và bookings
select *
from flights;
select *
from bookings;

--2. Mô phỏng lỗi và Rollback
begin;
--a. Thực hiện lại các bước trên nhưng nhập sai flight_id trong bảng bookings
update flights
set available_seats = available_seats - 1
where flight_id = 1;

insert into bookings(flight_id, customer_name)
values (99, 'Nguyen Van A');

--b Gọi ROLLBACK; để hủy toàn bộ thay đổi
rollback;

--c. Kiểm tra lại dữ liệu và chứng minh rằng số ghế không thay đổi
select *
from flights;
select *
from bookings;