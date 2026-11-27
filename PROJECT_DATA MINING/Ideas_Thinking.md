
1. CÁC DỮ LIỆU BỊ THIẾU:
  + name: tên không quan trọng lắm trong việc phân tích nhưng có thể để chỉnh đích danh trong báo cáo khi phân tích xong sau này --> giữ lại
  
  + developer: tên cửa dev thì thường sẽ có nhưng có những game được đánh dấu là 1 app để chạy phần mềm như Appetest, Demo, server, free, soundtrack ... và game miễn phí (game cộng đồng được up lên từ bản đầu là bản web) --> có thể điền là "Unknown" cho những game mà bị thiếu cột này
  
  + pulisher: tên của publisher có thể trùng với tên dev nên thường bên steam sẽ hiện pulisher cùng với dev, nhưng một số trường hợp thì chỉ hiện tên của dev --> thiếu cột publisher, drop cột publisher.
  
  + score_rank: bị thiết trầm trọng, khoảng hơn 99% với tỷ lệ là chỉ 48/86543 quan sát. Điểm tối đa là 100 và điểm trung bình là 99 - quá cao so với mặt bằng chung nhưng cũng không thể bỏ cột vì liên quan đến việc phân tích và dự đoán xem tỉ lệ thành công của các game. Nguyên nhân cho việc có dòng có score_rank có dòng không là 48 dòng này đều là game có userscore > 0, tức chỉ game được xếp hạng mới có điểm, nên mẫu bị thiên lệch chọn mẫu --> Nên score_rank chưa phản ánh hết được chất lượng của game, cần kiểm tra xem review có tương quan (liên hệ với nhau) với rank_game như thế nào để xem đánh giá rank_game có sát với review hay không --> Sau đó quyết định là có thể dựa vào positive_ratio để thay cho score_rank (tuy nhiên positive ratio cần kiểm tra về tỉ lệ giữa positive và negative)
  
  + price: có tổng cộng 14 game có price để trống, các game này có đặc điểm chung là không có đánh giá, owers từ 0 đến 2,000,000 và không có tên developer lẫn publisher. Các game có xu hướng là demo, review, game lậu, game copy và các phiên bản đặc biệt, hoặc được Closed trò chơi --> Các ô trống trong cột price trong trường hợp này có thể xóa đi hoặc ngó lơ
  
  + initialprice: 
  
  + discount

2. CÁC DỮ LIỆU BẤT THƯỜNG:
  + owers: trong bảng là khoảng giữa tầm 1tr đến 3tr hơn, bảng dữ liệu nhận định dạng string qua cấu trúc "1, 0000, 0000 .. 3, 000, 000" với dạng mẫu như trên --> phải dùng hàm .str.replace() để thay thế dấu phẩy giữa càng hàng và regex = False để xét cho nhanh hơn chứ không phải toàn bộ các ký tự --> dùng hàm split("\*s\.\.\s*", expand = True) để dùng cấu trúc như trên và ép tách thành 2 cột bằng expand = True --> ép từ string sang dạng số (int64)