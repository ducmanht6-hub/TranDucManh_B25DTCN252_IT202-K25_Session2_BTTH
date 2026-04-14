create database books;

create table book (
    MaSach char(5) primary key,
    TenSach varchar(200) not null,
    SoLuong int check (SoLuong >= 0),
    GiaThue decimal(10,2) default 5000
);

-- CHAR(5) → mã cố định 5 ký tự (tiết kiệm bộ nhớ)
-- VARCHAR(200) → tên linh hoạt
-- CHECK (SoLuong >= 0) → không cho nhập số âm
-- DEFAULT 5000 → không nhập thì tự là 5000

alter table book
add NgayNhap date;

create table BORROW_BOOKS (
    MaMuon int auto_increment primary key,
    MaSach char(5) not null,
    NgayMuon date,
    foreign key (MaSach) references BOOK(MaSach)
);

