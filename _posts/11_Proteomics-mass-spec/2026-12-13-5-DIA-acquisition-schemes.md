---
layout: post
title: "DIA: các sơ đồ thu dữ liệu (acquisition schemes)"
status: ongoing
categories: biology
author: exma23
---
# **Tổng quan**

Bài 4 mô tả DDA: sau mỗi phổ MS1, máy chọn vài peak mạnh nhất, cô lập từng cái một, bẻ vỡ và đo phổ MS2. Cách này cho phổ MS2 sạch, nhưng có hai nhược điểm. Peptide ít thường bị bỏ qua, và một peptide có thể được chọn ở lần chạy này nhưng không ở lần chạy khác, sinh ra giá trị thiếu.

DIA (data-independent acquisition) đổi cách chọn. Máy không nhìn vào MS1 để quyết định bẻ vỡ cái gì. Thay vào đó, nó lặp đi lặp lại một danh sách cửa sổ m/z định sẵn. Trong mỗi cửa sổ, mọi precursor được bẻ vỡ cùng lúc.

| | DDA | DIA |
| --- | --- | --- |
| Chọn precursor | Theo dữ liệu MS1, trong lúc chạy | Theo danh sách cửa sổ định sẵn |
| Mỗi phổ MS2 chứa | Mảnh của thường một precursor | Mảnh của mọi precursor trong cửa sổ |
| Phổ MS2 | Đơn giản | Phức tạp, chồng chéo |
| Độ phủ | Peptide mạnh được ưu tiên | Mọi m/z trong dải được đo đều đặn |
| Định lượng | Diện tích đỉnh của precursor ở MS1 | Diện tích đỉnh của các mảnh ở MS2 |

Cái giá của DIA là phổ MS2 rất phức tạp, nên cần phần mềm chuyên dụng để tách tín hiệu. Hai mươi năm qua, người ta đề xuất rất nhiều sơ đồ thu dữ liệu DIA khác nhau. Bài này đi qua các sơ đồ đó, theo cách phân loại của Lou và Shui (2024). Phần phân tích dữ liệu DIA sẽ ở bài sau.

*Nguồn: Lou & Shui (2024), phần mở đầu; Module 4 (Roux-Dalvai 2024), slide 14–19. Bảng so sánh là cách mình tổng hợp từ hai nguồn.*

# **1. Bốn khái niệm cần nắm trước**

**Cửa sổ cô lập (isolation window).** Một khoảng m/z mà quadrupole cho đi qua để bẻ vỡ (bài 3). Ví dụ, cửa sổ 400–425 rộng 25 m/z. Cửa sổ càng rộng thì càng nhiều precursor bị bẻ vỡ cùng lúc.

**Độ chọn lọc (selectivity) và nhiễu chéo (interference).** Nếu một cửa sổ chứa mười precursor, phổ MS2 chứa mảnh của cả mười, chồng lên nhau. Phần mềm khó biết mảnh nào thuộc precursor nào. Cửa sổ hẹp hơn thì độ chọn lọc cao hơn và nhiễu chéo ít hơn.

**Chu kỳ (cycle) và thời gian chu kỳ (cycle time).** Một chu kỳ là một lượt máy đo hết mọi cửa sổ, thường kèm một phổ MS1. Thời gian chu kỳ là thời gian của một lượt đó:

\[ \text{thời gian chu kỳ} = \text{số phổ} \times \text{thời gian mỗi phổ} \]

**Số điểm trên mỗi đỉnh.** Một peptide chỉ ra khỏi cột trong vài giây. Mỗi chu kỳ đo nó một lần. Để dựng lại đỉnh sắc ký và định lượng chính xác, cần tối thiểu 6, lý tưởng là 9 điểm đo trên mỗi đỉnh (Module 4, slide 23). Vì vậy:

\[ \text{thời gian chu kỳ cần thiết} = \frac{\text{độ rộng đỉnh trung bình}}{\text{số điểm tối thiểu}} \]

Ví dụ ở slide 24–25 của Module 4: đỉnh rộng trung bình 20 giây, cần 9 điểm, nên chu kỳ phải ngắn hơn 20 / 9 ≈ 2,2 giây. Một sơ đồ gồm một MS1 (118 ms) và 30 cửa sổ 20 m/z phủ 400–1000, mỗi MS2 mất 54 ms, có thời gian chu kỳ 118 + 30 × 54 = 1.738 ms ≈ 1,7 giây. Con số này nhỏ hơn 2,2 giây, nên đạt yêu cầu.

**Bài toán đánh đổi.** Slide 28 của Module 4 tóm tắt bốn yếu tố kéo nhau:

1. **Độ rộng cửa sổ:** hẹp thì phổ đơn giản hơn, nhưng cần nhiều cửa sổ hơn.
2. **Dải m/z cần phủ:** rộng thì phủ được nhiều peptide hơn, nhưng cần nhiều cửa sổ hơn.
3. **Thời gian chu kỳ:** phải đủ ngắn để có đủ điểm trên mỗi đỉnh.
4. **Độ phân giải (với Orbitrap):** cao thì đo chính xác hơn, nhưng mỗi phổ lâu hơn.

Gần như mọi sơ đồ DIA trong bài này là một cách khác nhau để giải bài toán đánh đổi này.

*Nguồn: Module 4, slide 22–25, 28. Công thức thời gian chu kỳ cần thiết và phép tính 1.738 ms theo slide 24–25.*

# **2. Cách phân loại**

Lou và Shui chia các sơ đồ DIA theo cách thiết kế cửa sổ cô lập precursor:

1. **Full-scan DIA:** một cửa sổ duy nhất phủ toàn bộ dải m/z.
2. **Windowed DIA:** chia dải m/z thành nhiều cửa sổ. Đây là nhóm phổ biến nhất hiện nay, gồm năm nhánh:
    - Cửa sổ rộng (wide-window)
    - Cửa sổ hẹp (narrow-window)
    - Cửa sổ chồng lấn (overlapping-window)
    - Quadrupole quét (scanning quadrupole)
    - Tăng cường bằng PASEF (PASEF-enhanced)
3. **Các phương pháp không theo quy ước (unconventional):** kết hợp nhiều chế độ (mixed-mode), hoặc bơm mẫu trực tiếp không qua LC (direct-infusion).

Ngoài ra, **MS1-enhanced** là một kiểu cài đặt riêng: thêm hoặc chia nhỏ phổ MS1. Về nguyên tắc, nó có thể kết hợp với bất kỳ sơ đồ nào ở trên.

Hình 1B của bài báo vẽ dòng thời gian phát triển từ năm 2003 đến 2023.

*Nguồn: Lou & Shui (2024), mục "DIA data acquisition schemes" và Hình 1.*

# **3. Full-scan DIA: một cửa sổ cho tất cả**

**Nguyên lý.** Cô lập mọi precursor trong cả dải m/z dự kiến, ví dụ 300–1600, và bẻ vỡ tất cả trong một phổ MS2 duy nhất mỗi chu kỳ.

**Các phương pháp:**

| Năm | Tên | Máy | Điểm chính |
| --- | --- | --- | --- |
| 2003 | Shotgun-CID | TOF với nguồn ESI | Bẻ vỡ ngay trong nguồn ion. Chạy mỗi mẫu hai lần: một lần ở điện áp thấp để đo precursor nguyên vẹn, một lần ở điện áp cao để đo mảnh |
| 2005 | MS^E | Waters Synapt | Bẻ vỡ trong buồng va chạm; chuyển đổi năng lượng va chạm để xen kẽ phổ MS1 và MS2 trong cùng một lần chạy |
| 2006 | HDMS^E | Waters Synapt HDMS | Như MS^E, thêm một bước tách bằng ion mobility (traveling wave) |
| 2011 | All-ion fragmentation (AIF) | Thermo Exactive | Cùng ý tưởng xen kẽ MS1 và MS2 |
| 2014 | UDMS^E | Waters Synapt G2-S | Năng lượng va chạm thay đổi theo thời gian trôi qua bộ ion mobility, để tránh bẻ vỡ quá ít hoặc quá nhiều |

**Nhược điểm.** Mọi precursor bị bẻ vỡ cùng lúc, nên phổ MS2 cực kỳ phức tạp và khó diễn giải.

*Nguồn: Lou & Shui (2024), mục "Full-scan DIA" và Hình 2A.*

# **4. Windowed DIA với cửa sổ rộng**

## 4.1. Chia dải m/z thành nhiều cửa sổ

Để giảm nhiễu chéo, windowed DIA chia dải m/z thành nhiều đoạn, mỗi đoạn một phổ MS2 trong mỗi chu kỳ.

**Cửa sổ cố định hay cửa sổ thay đổi?** Precursor không phân bố đều trên trục m/z. Theo dữ liệu của nền tảng proteomics Québec, khoảng 90% precursor peptide nằm trong khoảng m/z 350–870 (Module 4, slide 27).

- **Cửa sổ cố định:** ví dụ 34 cửa sổ bằng nhau phủ 350–1200. Mỗi cửa sổ đơn giản hơn so với full-scan, nhưng cửa sổ ở vùng đông precursor vẫn chứa nhiều hơn hẳn cửa sổ ở vùng thưa.
- **Cửa sổ thay đổi (variable windows):** cửa sổ hẹp ở vùng đông, rộng ở vùng thưa, để mỗi cửa sổ chứa số precursor gần bằng nhau. Kích thước cửa sổ thường được suy ra từ một thư viện phổ, hoặc từ tổng dòng ion (TIC) của các lần chạy trước. Kết quả là mọi phổ MS2 có độ phức tạp tương đương (Module 4, slide 29).

## 4.2. Các phương pháp cửa sổ rộng

Cửa sổ rộng là kiểu DIA phổ biến nhất, vì dễ cài đặt và tương thích với nhiều loại máy.

| Năm | Tên | Máy | Thiết kế cửa sổ |
| --- | --- | --- | --- |
| 2004 | DIA gốc (Venable et al.) | LTQ | Cửa sổ 10 m/z phủ 400–1400: 100 phổ MS2, chu kỳ khoảng 35 giây |
| 2010 | XDIA | LTQ-Orbitrap XL | Cửa sổ 20 m/z phủ 400–1000: 60 phổ MS2 mỗi chu kỳ, vì mỗi cửa sổ được đo hai lần (ETD, và ETD rồi CID) |
| 2012 | FT-ARM | LTQ-FT hoặc LTQ Orbitrap | Cửa sổ 100 m/z phủ 500–1000; phổ MS2 độ phân giải cao |
| 2012 | SWATH-MS | TripleTOF 5600 | Cửa sổ 25 m/z phủ 400–1200; năng lượng va chạm tối ưu riêng cho từng cửa sổ |
| 2015 | HRM | Orbitrap (Biognosys) | Phổ MS2 độ phân giải cao kết hợp cửa sổ thay đổi, vẫn giữ thời gian chu kỳ hợp lý |
| — | DIA-FAIMS | Quadrupole–FAIMS–MS, ví dụ Exploris 480 | FAIMS tách thêm precursor, cho dải động rộng hơn, nhạy hơn và phổ MS2 sạch hơn |
| — | Zeno SWATH | Q-TOF có Zeno trap | Zeno trap gom mảnh và nhả đồng bộ với xung của TOF; duty cycle trên 90%, nhạy hơn Q-TOF 4–20 lần |
| 2020 | diaPASEF | timsTOF (Bruker) | Xem mục 8 |

**Tính tay cho DIA gốc năm 2004:** dải 400–1400 rộng 1.000 m/z, chia cho 10 m/z được 100 cửa sổ. Chu kỳ 35 giây cho 100 phổ, tức khoảng 0,35 giây mỗi phổ. Với đỉnh rộng 20 giây, chu kỳ 35 giây nghĩa là chưa tới một điểm đo trên mỗi đỉnh, quá chậm để định lượng. Đây là lý do máy nhanh hơn là điều kiện để DIA trở nên thực dụng.

**Tính tay cho SWATH:** dải 400–1200 rộng 800 m/z, chia cho 25 m/z được 32 cửa sổ.

**Duty cycle** là tỉ lệ ion thực sự được dùng để đo so với tổng số ion đi vào. Duty cycle trên 90% nghĩa là gần như không lãng phí ion.

Điểm quan trọng nhất của SWATH-MS: công trình này xây dựng chiến lược dùng **thư viện phổ (spectral library)** để tách các phổ MS2 phức tạp. Đây vẫn là nền tảng của nhiều phần mềm phân tích DIA hiện nay.

*Nguồn: Lou & Shui (2024), mục "Wide-window DIA" và Hình 2B–C; Module 4, slide 27, 29. Các phép tính số cửa sổ, thời gian mỗi phổ, so sánh với đỉnh 20 giây, và định nghĩa duty cycle là của mình.*

## 4.3. Tăng cường MS1 (MS1-enhanced)

Một số sơ đồ cải thiện phổ MS1, bằng cách chia nhỏ dải m/z hoặc chèn thêm phổ MS1 vào mỗi chu kỳ. Cách này thường dùng trên Orbitrap. Nó tận dụng phép đo khối lượng chính xác, độ phân giải cao (HR/AM) và dải động rộng để hỗ trợ nhận diện, và để định lượng ở mức MS1.

| Năm | Tên | Thiết kế |
| --- | --- | --- |
| 2014 | WiSIM-DIA | Trên Orbitrap Fusion Tribrid, chạy song song: Orbitrap đo MS1 ở độ phân giải 240.000, bẫy ion đo MS2 nhanh. Ba phổ MS1, mỗi phổ phủ 200 m/z, chèn trước phổ MS2 thứ 1, 18 và 35 trong 51 phổ MS2, phủ 400–1000. Chu kỳ khoảng 3,6 giây |
| — | HRMS1-DIA | Cửa sổ cố định 15 m/z từ 400 đến 1200. Ba phổ MS1 toàn dải chèn đều vào 54 phổ MS2. Chu kỳ khoảng 5,23 giây, nhưng khoảng cách giữa hai lần đo MS1 chỉ 1,74 giây |
| 2021 | BoxCar DIA | Bốn phổ MS1 (một phổ toàn dải, ba phổ mỗi phổ một phần ba dải m/z), rồi 24 cửa sổ thay đổi cho MS2 |

Ở BoxCar DIA, ba phổ MS1 sau không chia dải m/z thành ba khối liền nhau. Dải m/z được chia thành nhiều đoạn nhỏ, và mỗi phổ lấy một phần ba số đoạn, xen kẽ nhau. Cách này giúp mật độ precursor trong mỗi phổ MS1 cân bằng hơn.

**Tính tay cho HRMS1-DIA:** ba phổ MS1 mỗi chu kỳ 5,23 giây, nên cứ khoảng 5,23 / 3 ≈ 1,74 giây có một phổ MS1. Đỉnh 20 giây vì thế có khoảng 11 điểm ở mức MS1, dù chỉ có khoảng 4 điểm ở mức MS2.

*Nguồn: Lou & Shui (2024), mục "MS1-enhanced wide-window DIA" và Hình 2D. Phép tính số điểm trên đỉnh 20 giây là của mình.*

# **5. Windowed DIA với cửa sổ hẹp**

Mọi phương pháp cửa sổ rộng đều gặp cùng một vấn đề: độ chọn lọc precursor không đủ, nên khó biết mảnh nào thuộc precursor nào. Cách giải trực tiếp là dùng cửa sổ hẹp như DDA, khoảng 2 m/z, hoặc 2–5 m/z, nhưng vẫn quét mọi m/z một cách có hệ thống.

**Vấn đề của cửa sổ hẹp.** Tính tay với cửa sổ 2 m/z phủ 400–900 (dải rộng 500 m/z): cần 500 / 2 = 250 phổ MS2 mỗi chu kỳ.

- Trên Orbitrap, mỗi phổ MS2 ở độ phân giải 30.000 mất khoảng 54 ms (Module 4, slide 25). Chu kỳ là 250 × 54 ms = 13,5 giây, quá chậm.
- Trên Orbitrap Astral, tốc độ khoảng 200 phổ mỗi giây, tức khoảng 5 ms mỗi phổ. Chu kỳ là 250 × 5 ms = 1,25 giây, đủ nhanh.

Có hai cách giải quyết.

## 5.1. Chạy nhiều lần (multi-injection)

Chia dải m/z cho nhiều lần tiêm mẫu, mỗi lần tiêm chỉ phủ một phần. Ví dụ ở Hình 2E của bài báo: 2 m/z phủ 400–900 cần 250 phổ nếu chạy một lần, nhưng chia cho 5 lần tiêm thì mỗi chu kỳ chỉ còn 50 phổ.

| Năm | Tên | Máy | Thiết kế |
| --- | --- | --- | --- |
| 2009 | PAcIFIC | LTQ Orbitrap XL | Cửa sổ 2,5 m/z, chồng lấn 1 m/z; mỗi lần tiêm phủ 15 m/z; cần 67 lần tiêm để phủ 400–1400, khoảng 4,2 ngày cho một mẫu. Năm 2011, trên Orbitrap Velos nhanh hơn, giảm còn khoảng 2 ngày |
| — | PASS-DIA | Q Exactive HF | 7 lần tiêm phủ 350–1400, cửa sổ 2 m/z không chồng lấn; 5 phổ MS1 và 75 phổ MS2 mỗi chu kỳ |
| 2021 | PulseDIA | — | 2–5 lần tiêm phủ 400–1200, cửa sổ thay đổi. Cửa sổ không liền nhau: 28 đoạn được chia nhỏ thành số đoạn con bằng số lần tiêm, mỗi lần tiêm lấy một đoạn con |

**Tính tay cho PAcIFIC:** dải 1.000 m/z chia cho 15 m/z mỗi lần tiêm được khoảng 67 lần tiêm. Đây là ví dụ cực đoan của việc đổi thời gian máy lấy độ chọn lọc.

## 5.2. Chạy một lần (single-injection)

| Năm | Tên | Máy | Thiết kế |
| --- | --- | --- | --- |
| 2014 | pSMART | Q Exactive | Cửa sổ thay đổi: 5 m/z cho 400–800, 10 m/z cho 800–1000, 20 m/z cho 1000–1200. Chu kỳ khoảng 26 giây với 5 MS1 và 110 MS2, tức khoảng một phổ MS2 cho mỗi đỉnh. Để định lượng, cứ 20 phổ MS2 lại chèn một MS1, nên MS1 được đo khoảng mỗi 5 giây |
| 2018 | RTwinDIA | Orbitrap Fusion Lumos | Thu hẹp dải m/z theo thời gian: 400–600 trong nửa đầu gradient, 600–800 từ 50% đến 75%, 800–1000 trong một phần tư cuối. Cửa sổ 5 m/z phủ 200 m/z, nên 40 phổ MS2 mỗi chu kỳ, chu kỳ khoảng 3,2 giây |
| 2023 | DIA cửa sổ hẹp trên Orbitrap Astral | Orbitrap Astral | Cửa sổ 2 m/z phủ 380–980, một lần tiêm |

RTwinDIA dựa trên một quan sát: m/z của peptide và thời điểm nó ra khỏi cột có liên hệ với nhau. Peptide nặng hơn thường ra khỏi cột muộn hơn, nên không cần quét cả dải m/z ở mọi thời điểm.

**Orbitrap Astral.** Máy này đo song song: Orbitrap đo MS1 ở độ phân giải 240.000 (tại m/z 200), còn bộ phân tích Astral đo MS2 với tốc độ khoảng 200 Hz và độ phân giải 15.000. Với cửa sổ 2 m/z phủ 380–980, gần 10.000 nhóm protein được phát hiện từ mẫu HEK293, chạy lặp ba lần. Khoảng 95% nhóm protein có hệ số biến thiên (CV) dưới 20%, cho thấy độ lặp lại rất tốt. Module 4 (slide 57–59) cũng nêu: Astral cho phép DIA cửa sổ 2 Th ở độ phân giải 80.000, hơn 11.000 protein trong 45 phút, và hơn 8.000 protein với gradient 5 phút (HeLa).

Hệ số biến thiên (CV) là độ lệch chuẩn chia cho trung bình, đo độ lặp lại giữa các lần chạy. CV dưới 20% nghĩa là ba lần chạy cho kết quả gần nhau.

*Nguồn: Lou & Shui (2024), mục "Narrow-window DIA" và Hình 2E; Module 4, slide 25, 57–59. Các phép tính 250 phổ, 13,5 giây, 1,25 giây, 67 lần tiêm, định nghĩa CV, và giải thích liên hệ m/z với retention time là của mình.*

# **6. Windowed DIA với cửa sổ chồng lấn và giải chồng (demultiplexing)**

**Ý tưởng.** Cửa sổ hẹp cho độ chọn lọc cao nhưng chu kỳ dài. Cửa sổ chồng lấn đi đường vòng: máy vẫn đo bằng cửa sổ rộng, nhưng sắp xếp các cửa sổ chồng lên nhau theo một quy luật biết trước. Sau khi đo, phần mềm giải ra tín hiệu của từng vùng nhỏ hơn. Bước này gọi là **giải chồng (demultiplexing)**.

## 6.1. Ba kiểu thiết kế

**MSX (2013).** Phủ 500–900 với 20 phổ MS2 mỗi chu kỳ. Dải m/z được chia đều thành 100 đoạn, mỗi đoạn 4 m/z. Mỗi phổ chứa ngẫu nhiên 5 đoạn 4 m/z không liền nhau, tổng cộng 20 m/z. Sắp xếp các đoạn thay đổi ở mỗi chu kỳ: mỗi đoạn xuất hiện đúng một lần mỗi chu kỳ, ở các vị trí phổ khác nhau, và hai phổ ở hai chu kỳ liền nhau có chung không quá một đoạn. Sau khi đo, mỗi phổ 20 m/z được giải chồng thành 5 vùng 4 m/z, nên độ chọn lọc tăng 5 lần mà không cần cửa sổ hẹp thật.

Kiểm tra: 400 m/z chia cho 4 m/z được 100 đoạn, và 20 phổ × 5 đoạn = 100 đoạn. Mỗi đoạn được đo đúng một lần mỗi chu kỳ.

MSX cần máy giữ được ion từ nhiều đoạn con trước khi bẻ vỡ chung. Các máy Orbitrap hiện đại làm được điều này nhờ quadrupole để cô lập, kết hợp một ion-routing multipole (IRM) cạnh C-trap để lưu ion. Module 4 (slide 31) mô tả MSX-DIA với 5 cửa sổ 4 Th mỗi phổ.

**Chồng lấn giữa các chu kỳ: staggered DIA (2018, Q Exactive).** Chu kỳ lẻ phủ 500–900, chu kỳ chẵn phủ 490–890, với cửa sổ 20 m/z. Cửa sổ của hai chu kỳ lệch nhau nửa cửa sổ, nên mỗi cửa sổ 20 m/z bị cắt đôi. Kết quả là 41 vùng 10 m/z, hệ số giải chồng là 2. Module 4 (slide 30) mô tả cùng ý: cửa sổ dịch đi giữa hai chu kỳ để mỗi phổ có độ phức tạp thấp hơn.

Kiểm tra: dải 490–900 rộng 410 m/z, chia cho 10 m/z được 41 vùng.

**Chồng lấn trong cùng chu kỳ: μDIA (Bruker Impact II).** Cửa sổ 9 m/z, chồng lấn 3 m/z (tức hai cửa sổ liền nhau lệch nhau 6 m/z), phủ 400–1115. Mỗi chu kỳ có 120 phổ MS2, chu kỳ khoảng 3,4 giây. Kết quả là 236 vùng 3 m/z và hai vùng 6 m/z.

**BoxCarmax (2021, Orbitrap Fusion Lumos)** kết hợp ý tưởng gộp đoạn con của MSX với cách chia MS1 kiểu BoxCar, phủ 357–1197 chỉ trong bốn lần tiêm, nhưng không giải chồng được.

## 6.2. Giải chồng là một bài toán đại số tuyến tính

Đây là phần thân thuộc với người học CS. Thuật toán giải chồng ra đời cùng MSX, và được cài đặt trong Skyline và msconvert. Nó đưa vấn đề về dạng:

\[ R = P \cdot D \]

- **R:** ma trận cường độ đo được. Mỗi hàng là một phổ thật, mỗi cột là một ô m/z.
- **P:** ma trận "có mặt". Mỗi hàng là một phổ, mỗi cột là một vùng giải chồng. Phần tử bằng 1 nếu vùng đó nằm trong cửa sổ của phổ đó, bằng 0 nếu không.
- **D:** ma trận cần tìm. Mỗi hàng là một vùng giải chồng, mỗi cột là một ô m/z.

Vì cường độ không thể âm, D được tìm bằng bình phương tối thiểu không âm (non-negative least squares, NNLS).

**Ví dụ tính tay.** Xét một ô m/z (tức một cột) và ba vùng nhỏ r₁, r₂, r₃. Có ba phổ đo được:

- Phổ 1 phủ r₁ và r₂, đo được cường độ 7.
- Phổ 2 phủ r₂ và r₃, đo được 9.
- Phổ 3 ở rìa, chỉ phủ r₁, đo được 3.

Hệ phương trình là r₁ + r₂ = 7, r₂ + r₃ = 9, r₁ = 3. Giải ra r₁ = 3, r₂ = 4, r₃ = 5. Ta đã tách được tín hiệu của ba vùng nhỏ từ ba phổ của các cửa sổ lớn.

```python
import numpy as np
from scipy.optimize import nnls

P = np.array([[1, 1, 0],   # phổ 1 phủ r1, r2
              [0, 1, 1],   # phổ 2 phủ r2, r3
              [1, 0, 0]])  # phổ 3 chỉ phủ r1
R = np.array([7, 9, 3])    # cường độ đo được ở một ô m/z
D, residual = nnls(P, R)
print(D)   # [3. 4. 5.]
```

Ma trận P ở Hình 2H của bài báo có dạng các hàng 11000, 01100, 00110, 00011: mỗi phổ phủ hai vùng liền nhau, giống phổ 1 và phổ 2 trong ví dụ trên. Một số phần mềm như EncyclopeDIA có thuật toán giải chồng riêng.

*Nguồn: Lou & Shui (2024), mục "Overlapping-window DIA", Hình 2F–H; Module 4, slide 30–31. Ví dụ ba vùng, đoạn code (đã chạy thử), và các phép kiểm tra 100 đoạn, 41 vùng là của mình.*

# **7. DIA với quadrupole quét (scanning quadrupole)**

**Ý tưởng.** Quadrupole thông thường nhảy từng bước từ cửa sổ này sang cửa sổ khác. Năm 2017, Waters giới thiệu quadrupole quét: cửa sổ trượt liên tục theo thời gian, nhờ tăng tuyến tính điện áp xoay chiều (RF) và một chiều (DC) trên các thanh. Quadrupole thứ nhất (Q1) vừa quét qua dải m/z, vừa cho precursor trong cửa sổ đi qua. Việc này tạo ra thêm một chiều dữ liệu, gọi là chiều Q1.

**Cách dùng trên máy Q-TOF.** Máy TOF đo rất nhiều phổ trong lúc quadrupole trượt. Các phổ này được cộng lại theo các ô Q1 định trước. Ví dụ trong bài báo:

- Dải 400–900 chia thành 200 ô Q1, mỗi ô 2,5 m/z.
- Cửa sổ Q1 rộng 20 m/z.
- Mỗi ô Q1 nhận các phổ TOF trong một khoảng 22,5 m/z (20 + 2,5).
- Mỗi phổ TOF đóng góp vào 8 đến 9 ô (vì 20 / 2,5 = 8).

Cộng phổ theo cách này biến chiều Q1 thành một chiều rời rạc, giống như chiều ion mobility. Với mỗi mảnh, ta có thể vẽ cường độ của nó theo chiều Q1, thành một "đỉnh" giống đỉnh sắc ký. Đỉnh của đường này cho biết m/z của precursor sinh ra mảnh đó, với sai số lý tưởng bằng độ rộng một ô. Vùng gần giữa đỉnh chứa nhiều phổ TOF hơn vùng rìa.

Bài báo nhận xét rằng quadrupole quét cũng có thể xem là một kiểu cửa sổ chồng lấn trong cùng chu kỳ, với độ chọn lọc precursor cao hơn.

| Năm | Tên | Máy | Thiết kế |
| --- | --- | --- | --- |
| 2017 | SONAR | Waters Xevo G2-XS | MS1 và MS2 xen kẽ, cùng thời gian quét quadrupole qua 400–900. Precursor nhận năng lượng va chạm thấp, mảnh nhận năng lượng cao tăng dần. 200 ô Q1, mỗi ô 2,5 m/z |
| 2021 | Scanning SWATH | TripleTOF 6600 | MS2 trong 400–900, ô Q1 rộng 2 m/z |

*Nguồn: Lou & Shui (2024), mục "Scanning quadrupole-based DIA" và Hình 2I. Phép tính 20 / 2,5 = 8 là của mình.*

# **8. DIA tăng cường bằng PASEF (máy timsTOF)**

## 8.1. Nhắc lại TIMS và PASEF

TIMS (trapped ion mobility spectrometry) giữ ion trong một ống bằng dòng khí và điện trường, rồi nhả chúng ra theo độ linh động (bài 3). Theo bài báo, ion có m/z cao thường có độ linh động thấp hơn (giá trị 1/K₀ cao hơn), và được nhả ra khỏi TIMS sớm hơn ion có m/z thấp. K₀ là độ linh động đã chuẩn hoá; 1/K₀ là đơn vị phổ biến trên trục ion mobility của timsTOF.

**PASEF (2015).** Đây là cách điều khiển máy: quadrupole được dịch chuyển theo thời gian quét của TIMS. Khi TIMS nhả ra các ion có độ linh động nhất định, quadrupole đã đứng sẵn ở m/z của chúng. Nhờ vậy tốc độ lấy mẫu precursor tăng mạnh. Trên mẫu ít phức tạp, PASEF thu được gần 100% dòng ion mảnh.

Năm 2017, Bruker ra timsTOF Pro với bộ TIMS kép: một phần gom ion trong khi phần kia đang quét. Thời gian chuyển giữa hai phần rất ngắn, nên duty cycle gần 100%.

## 8.2. diaPASEF (2020)

diaPASEF mở rộng PASEF sang DIA. Cửa sổ thu dữ liệu giờ là **cửa sổ hai chiều**: một chiều m/z, một chiều độ linh động.

- Một lần TIMS nhả hết ion gọi là một **diaPASEF scan**, hay một **frame**.
- Vì precursor tạo thành một "đám mây" trên mặt phẳng m/z–độ linh động, mỗi frame thường chứa nhiều cửa sổ hai chiều.

Bài báo gốc có sáu sơ đồ diaPASEF:

| Sơ đồ | Số frame mỗi chu kỳ | Số bước mỗi frame | Tổng số cửa sổ |
| --- | --- | --- | --- |
| Độ nhạy cao | 4 | 4 | 16 (xếp một hàng) |
| Tiêu chuẩn | 16 | 4 | 64 (xếp hai hàng) |

Với sơ đồ 16 frame, Meier et al. nhận diện 66.998 peptide thuộc 7.800 protein từ 200 ng HeLa đã cắt, chạy lặp ba lần. Charkow và Röst cho thấy dùng TIMS trong DIA tương đương thu nhỏ cửa sổ Q1 bốn lần, từ 25 m/z xuống 6,25 m/z. Module 4 (slide 55) nêu thêm: hơn 5.000 protein trong gradient 20 phút, tức 60 mẫu mỗi ngày.

**Cách thiết kế cửa sổ diaPASEF** gồm ba bước (Hình 3B):

1. Đóng khung vùng cần thu theo đám mây precursor.
2. Cắt theo trục m/z.
3. Vẽ các cửa sổ hai chiều trong mỗi đoạn m/z.

Kết quả thường là cửa sổ cắt mịn theo m/z nhưng thô theo độ linh động. Năm 2022, gói Python py_diAID tối ưu tự động các cửa sổ hai chiều này, tăng 6% số peptide nhận diện với mẫu thường và 28% số vị trí phospho với mẫu phosphoproteomics.

## 8.3. Các biến thể mới: Slice-PASEF, Synchro-PASEF, midiaPASEF

Ba phương pháp năm 2022 chia trục độ linh động rất mịn, và cho các cửa sổ chồng lấn nhau theo m/z giữa các cửa sổ và giữa các frame. Một precursor vì thế có thể nằm trong nhiều cửa sổ với các dải m/z khác nhau. Thiết kế của cả ba gồm bốn bước:

1. Định nghĩa vùng thu của một frame là một tứ giác hoặc đa giác phủ đám mây precursor.
2. Cắt trục độ linh động thành n đoạn (thường đều nhau), tạo một frame sơ bộ gồm n cửa sổ hai chiều.
3. Với mỗi đoạn độ linh động, chia dải m/z thành k mảnh.
4. Lấy một hoặc vài mảnh m/z liền nhau từ mỗi đoạn, tạo ra h frame.

| Tên | Thiết kế chính |
| --- | --- |
| **Slice-PASEF** (Szyrwiel et al.) | Ba sơ đồ 1, 2, 4 frame. Ở sơ đồ 2 frame, trục độ linh động được cắt thành 10 đoạn, mỗi đoạn chia cho hai frame. Điểm cắt m/z dịch sang phải qua ba chu kỳ liên tiếp, nên cửa sổ "giãn ra và co lại" theo một sơ đồ định sẵn. Mọi sơ đồ từ hai frame trở lên đều tự nhiên có cửa sổ chồng lấn giữa các chu kỳ |
| **Synchro-PASEF** (Skowronek et al.) | 927 đoạn độ linh động trong 100 ms quét TIMS, mỗi đoạn ứng với một xung TOF khoảng 110 µs, nên quadrupole trượt liên tục đồng bộ với xung TOF. Ví dụ sơ đồ 4 frame, cửa sổ cố định 25 m/z, phủ 100 m/z mỗi đoạn; hai cửa sổ liền nhau trong frame lệch 0,9 m/z. Phủ khoảng 935 m/z mỗi chu kỳ |
| **midiaPASEF** (Distler et al.) | Cũng 927 đoạn. Cửa sổ cố định 36 m/z ở mọi frame, hai cửa sổ liền nhau trong một đoạn độ linh động lệch 12 m/z, nên hệ số giải chồng là 3 chỉ riêng theo trục m/z. Đây là phương pháp chia tín hiệu mịn nhất hiện nay, đúng như tên gọi "maximizing information content in DIA-PASEF" |

Kiểm tra: 100 ms chia cho 927 đoạn là khoảng 108 µs mỗi đoạn, khớp với chu kỳ xung TOF khoảng 110 µs. Với midiaPASEF, 36 / 12 = 3.

Vì cả ba phương pháp đưa một precursor vào nhiều cửa sổ khác nhau, tín hiệu mảnh liên kết giữa các cửa sổ cho thêm thông tin để phát hiện tín hiệu thật và giảm nhiễu hoá học hay nhiễu điện tử.

*Nguồn: Lou & Shui (2024), mục "diaPASEF" và "Recent development of PASEF-enhanced DIA", Hình 3; Module 4, slide 54–55. Giải thích 1/K₀ và các phép kiểm tra 108 µs, 36/12 là của mình.*

# **9. Các phương pháp không theo quy ước**

**Kết hợp nhiều chế độ (mixed-mode):**

| Năm | Tên | Thiết kế |
| --- | --- | --- |
| 2016 | MMA (multi-mode acquisition, Waters) | Kết hợp nhiều kiểu DIA (cửa sổ rộng, hẹp, chồng lấn), và cả DDA lẫn targeted, điều chỉnh động bởi bộ lập lịch. Mục tiêu: lấy mẫu càng nhiều precursor càng tốt mà hạn chế bẻ vỡ chung |
| 2020 | DDIA | Chèn các phổ MS2 kiểu DDA giữa MS1 và các phổ MS2 kiểu DIA trong mỗi chu kỳ. Dữ liệu DDA tạo một thư viện nhỏ riêng cho lần chạy, có retention time chính xác, giúp cải thiện dự đoán phổ và RT cho phần DIA |
| 2023 | Hybrid-DIA | Mỗi chu kỳ, đo MS1 và phân tích để tìm peptide chuẩn gắn đồng vị nặng. Nếu có tín hiệu mong đợi, máy kích hoạt PRM, rồi các phổ MSX nhắm vào peptide nhẹ tương ứng, trước các phổ DIA cửa sổ rộng. Tỉ số tín hiệu/nhiễu của ba mảnh mạnh nhất tăng khoảng 8 lần; số phosphopeptide định lượng được tăng gấp đôi trong một bộ dữ liệu benchmark |

**Bơm mẫu trực tiếp (direct infusion): DI-SPA (2020).** Không dùng LC. Precursor được tách trong pha khí bằng FAIMS và quadrupole. FAIMS kết hợp cửa sổ hẹp làm phổ MS2 đơn giản hơn, và việc thay đổi điện áp bù theo từng bước tăng độ nhạy lấy mẫu. DI-SPA nhận diện và định lượng gần 500 protein mục tiêu trong vài phút, khoảng 3,5 protein mỗi giây, trên 132 mẫu.

*Nguồn: Lou & Shui (2024), mục "Unconventional methods".*

# **10. Điều này ảnh hưởng gì đến dữ liệu**

- **Sơ đồ cửa sổ là metadata bắt buộc.** Cùng là "DIA" nhưng cửa sổ 25 m/z cố định (SWATH), cửa sổ thay đổi (HRM), cửa sổ chồng lấn (staggered) hay cửa sổ 2 m/z (Astral) cho dữ liệu khác nhau về độ chọn lọc, độ sâu và mức nhiễu chéo. Khi gộp dữ liệu PRIDE, cần ghi lại độ rộng cửa sổ, số cửa sổ, có chồng lấn hay không, và dải m/z.
- **Dải m/z giới hạn những gì có thể thấy.** Precursor nằm ngoài dải m/z được quét sẽ không bao giờ được đo. RTwinDIA còn thay đổi dải m/z theo thời gian.
- **Thời gian chu kỳ ảnh hưởng đến định lượng.** Ít điểm trên đỉnh thì diện tích đỉnh kém chính xác. Sơ đồ có chu kỳ dài như pSMART dựa nhiều vào MS1 để định lượng.
- **Định lượng ở mức nào.** DIA thường định lượng bằng diện tích đỉnh của các mảnh ở MS2 (Module 4, slide 18). Các sơ đồ MS1-enhanced định lượng thêm ở MS1. Hai cách này không hoàn toàn so sánh được với nhau.
- **Dữ liệu chồng lấn cần giải chồng trước khi phân tích.** File từ staggered DIA hay MSX cần được giải chồng (ví dụ bằng msconvert) hoặc dùng phần mềm hiểu được sơ đồ đó.
- **Dữ liệu diaPASEF có thêm chiều ion mobility.** Cần phần mềm xử lý được chiều này, như DIA-NN.
- **Kích thước dữ liệu.** Theo Module 4 (slide 60), mỗi file Orbitrap Astral nặng 10–20 GB, và một máy có thể tạo 1 TB dữ liệu mỗi ngày. Xử lý dữ liệu đã trở thành nút thắt cổ chai.

*Nguồn: Module 4, slide 18, 60–61; các hệ quả còn lại là suy luận của mình từ Lou & Shui (2024).*

# **Nguồn và đọc thêm**

- Lou, R. & Shui, W. (2024). [Acquisition and Analysis of DIA-Based Proteomic Data: A Comprehensive Survey in 2023](https://doi.org/10.1016/j.mcpro.2024.100712). *Molecular & Cellular Proteomics* 23(2), 100712. Mục "DIA data acquisition schemes" và Hình 1–3. Bài báo có phụ lục trực tuyến chi tiết hơn tại [Shui-Group.github.io/DIAReviewAppendix](https://Shui-Group.github.io/DIAReviewAppendix).
- Roux-Dalvai, F. (2024). Module 4: DIA, khoá Proteomics của bioinformatics.ca, slide 14–31, 54–61.
- Các bài trước trong series: bài 3 (cấu trúc máy: quadrupole, TIMS, Orbitrap, TOF), bài 4 (DDA: nhận diện, định lượng, suy luận protein).