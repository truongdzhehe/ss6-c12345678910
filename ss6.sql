create database QuanLyThuVien;
use QuanLyThuVien;
create table TacGia(
tacgia_id int primary key auto_increment,
 tentacgia varchar(100) not null,
 quoctich varchar(50)
);
create table DocGia(
MaDocGia int primary key auto_increment,
TenDocGia varchar(100) not null,
Diachi varchar(255),
SDT varchar(15) unique
);
insert into Tacgia(tentacgia,quoctich) value
 ('Nguyễn Nhật Ánh', 'Việt Nam'),
('J.K. Rowling', 'Anh'),
('Haruki Murakami', 'Nhật Bản'),
('Dale Carnegie', 'Mỹ');

insert into DocGia (TenDocGia,DiaChi,SDT) values
('Nguyễn Văn A', '123 Đường ABC, Hà Nội', '0901234567'),

('Trần Thị B', '456 Đường XYZ, TP.HCM', '0912345678'),

('Lê Văn C', '789 Đường LMN, Đà Nẵng', '0923456789'),

('Phạm Thị D', '101 Đường QRS, Hà Nội', '0934567890'),

('Hoàng Văn E', '202 Đường UVW, Cần Thơ', '0945678901');
 
 select *
 from tacgia
 where quoctich='VietNam';

select*
from docgia
where DiaChi='Hà Nội';

select TenDocGia,SDT
from docgia;

update docgia
set DiaChi='200 Đường XYZ, TP. Thủ Đức'
where MaDocGia ='2';

delete from tacgia where tacgia_id='3';

create table Sach(
	masach int primary key auto_increment,
    tensach varchar(200) not null,
    namxuatban int,
    matacgia int,
    foreign key(matacgia) references tacgia(tacgia_id)
);
 insert into Sach(tensach,namxuatban,matacgia) values
 ('Cho tôi xin một vé đi tuổi thơ', 2008, 1),
 ('Mắt biếc', 1990, 1),
 ('Harry Potter và Hòn đá Phù thủy', 1997, 2),
 ('Harry Potter và Phòng chứa Bí mật', 1998, 2),
 ('Đắc nhân tâm', 1936, 4);
 
 select *
 from Sach
 where namxuatban>=1990 and namxuatban<2000;
 
 select*
 from Sach
 where tensach in ('Harry Potter và Hòn đá Phù thủy','Harry Potter và Phòng chứa Bí mật');
 
 select *
 from Sach
 where matacgia=1 and namxuatban>2000;
 
 select *
from Sach
order by namxuatban DESC;

select *
from docgia
order by tendocgia ;

create table PhieuMuon(
maphieumuon int primary key auto_increment,
ngaymuon date,
ngaytra date null,
madocgia int,
foreign key (madocgia) references docgia(MaDocGia),
masach int,
foreign key (masach) references sach(masach)
);

alter table Sach
add TrangThai varchar(50);
UPDATE Sach
SET TrangThai = 'Còn hàng'
WHERE NamXuatBan < 2000
AND MaSach > 0;
UPDATE Sach
SET TrangThai = 'Mới nhập'
WHERE NamXuatBan >= 2000
AND MaSach > 0;

INSERT INTO PhieuMuon (MaDocGia, MaSach, NgayMuon, NgayTra)
VALUES
(1, 1, '2024-01-10', '2024-01-25'),
(2, 3, '2024-02-15', NULL),
(1, 2, '2024-03-01', '2024-03-15'),
(3, 4, '2024-03-05', NULL),
(5, 5, '2024-04-20', '2024-05-01');
SELECT *
FROM PhieuMuon
WHERE MaDocGia = 1;
SELECT *
FROM PhieuMuon
WHERE NgayTra IS NULL;

SELECT *
FROM PhieuMuon
WHERE MaDocGia = 1
  AND NgayTra IS NULL;
DELETE FROM PhieuMuon
WHERE MaDocGia = 1;
DELETE FROM DocGia
WHERE MaDocGia = 1;