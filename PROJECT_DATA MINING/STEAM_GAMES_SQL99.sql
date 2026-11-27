-- Tạo database mới tên STEAM_GAMES.
CREATE DATABASE STEAMDB
-- Chuyển ngữ cảnh làm việc sang database vừa tạo để các lệnh tiếp theo (tạo bảng, insert dữ liệu…) sẽ chạy trong STEAM_GAMES.
USE STEAMDB

CREATE TABLE STEAM_GAMES(
    id int,
    appid int,
    
)
