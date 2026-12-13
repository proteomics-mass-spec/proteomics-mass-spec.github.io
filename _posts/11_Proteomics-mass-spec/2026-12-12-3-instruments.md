---
layout: post
title: Cấu trúc máy khối phổ và ảnh hưởng đến dữ liệu
status: ongoing
categories: biology
author: exma23
---

Một máy khối phổ tổng quát thành bốn bộ phận:

1. Nguồn ion (ion source): ion hoá một phần phân tử trong mẫu và đưa chúng vào pha khí.
2. Bộ phân tích khối lượng (mass analyzer): dùng trường điện từ để điều khiển ion trong pha khí và tách chúng theo m/z.
3. Detector: ghi nhận sự có mặt của ion.
4. Bộ số hoá (digitizer, hay ADC): chuyển tín hiệu liên tục của detector thành một phổ số, rời rạc.

Kết quả là một phổ: trục x là m/z, trục y là cường độ, có thể là số đếm tuyệt đối hoặc tương đối. Các dòng máy khác nhau chỉ ở chỗ chúng ghép những bộ phận nào với nhau. Chính những khác biệt này làm dữ liệu từ các máy khác nhau không khớp hoàn toàn với nhau.

# **1. Tóm tắt**

1. Cột LC: một ống mảnh chứa hạt nhỏ phủ lớp kỵ nước C18. Peptide hoà trong nước được bơm qua cột. Trong 30–180 phút, dung môi chuyển dần từ chủ yếu là nước sang có nhiều acetonitrile. Peptide kỵ nước bám lâu hơn và ra khỏi cột muộn hơn. Thời điểm một peptide ra khỏi cột là retention time (RT).

2. Nguồn ion: ESI và MALDI
- ESI (electrospray ionization): nguồn ion dùng trong hầu hết thí nghiệm proteomics nối với LC. Đầu cột LC là một kim nhỏ đặt ở điện thế 3-5 kV. Chất lỏng phun ra thành các giọt nhỏ mang điện. Dung môi bay hơi, giọt co lại và tách ra, cho đến khi peptide thoát ra pha khí, thường mang điện tích 2+, 3+ hoặc 4+. Dòng khí nitơ hỗ trợ việc phun. Trong file Thermo, nguồn này ghi là NSI (nanospray ionization).
- MALDI: mẫu được trộn với một matrix hấp thụ tia UV và đặt lên bản kim loại. Laser bắn vào làm mẫu bay lên pha khí, và matrix trao proton cho peptide. Peptide trong MALDI thường chỉ mang 1+ (slide 9).

3. Ion guide: tập hợp các thanh hoặc vòng kim loại mang điện áp đổi chiều rất nhanh. Chúng tạo thành một "ống dẫn" bằng điện trường, giữ các ion tụm lại khi đi vào chân không.

4. Quadrupole (cần kiểm tra lại): bộ lọc thông dải theo m/z, gồm bốn thanh kim loại song song. Điện áp đặt lên các thanh kim loại là sự kết hợp của hai thành phần:
- DC (Direct Current): Điện áp một chiều không đổi (một cặp thanh mang điện áp dương \(+U\), cặp đối diện mang điện áp âm \(-U\)).
- RF (Radio Frequency): Điện áp xoay chiều tần số vô tuyến (\(V \cos(\omega t)\)), đổi chiều liên tục khoảng hàng triệu lần mỗi giây.
![Quadrupole](image.png)
Cách lọc như sau: Một ion bay dọc theo trục giữa bị kéo về phía một cặp thanh, rồi về phía cặp kia. Với một giá trị m/z nhất định, các lực kéo cân bằng nhau, và ion dao động nhưng vẫn đi thẳng qua được. Ion nhẹ hơn phản ứng quá mạnh và đâm vào thanh. Ion nặng hơn bị thành phần DC đẩy ra ngoài. Chỉ một cửa sổ m/z hẹp đi qua được, giống hệt một bộ lọc thông dải (band-pass filter) trong xử lý tín hiệu. Đổi điện áp thì cửa sổ dịch chuyển.

Quadrupole có hai cách dùng: cô lập precursor cho MS2 (chọn một precursor, với cửa sổ khoảng 0,2 đến 1,0 Th quanh m/z mong muốn) hoặc cho tất cả đi qua khi đo MS1 (mở cửa sổ rộng, ví dụ 400-1600 Th).

5. Buồng va chạm: HCD hoặc CID chứa một ít khí nitơ. Ion được tăng tốc vào buồng bằng một điện áp, va vào phân tử khí, và nóng dần lên bên trong cho đến khi một liên kết bị đứt. Va chạm làm một proton di chuyển đến một liên kết amide trên khung peptide, rồi liên kết đó đứt (Hình 8 của bài báo). CID thường cắt ở liên kết peptide, tức liên kết C-N giữa carbon của nhóm carbonyl và nitơ của nhóm amide. Các mảnh tạo ra có m/z dự đoán được, gọi là ion b và ion y.

Các cách bẻ vỡ khác nhau (HCD, CID trong bẫy ion, ETD) cắt peptide khác nhau, nên nhận diện được những peptide khác nhau. Một peptide phải vừa ion hoá tốt, vừa bẻ vỡ tốt, tức tạo ra đủ mảnh mang thông tin, thì mới được nhận diện.

6. Bẫy ion: bộ phận giữ ion lại (đoạn này không hiểu).

7. Bộ phân tích m/z
    - Orbitrap: gồm 2 phần chính. Một là lõi ở giữa (hình con suốt), một trục kim loại đặc, trơn nhẵn, bụng phình to ở chính giữa và nhọn/thon dần về hai đầu. Hai là vỏ bọc bên ngoài (hình thùng), giống như một chiếc thùng rượu nhỏ (hoặc vỏ kén) bằng kim loại bao quanh trục con suốt đó, nhưng được cắt đôi theo chiều ngang thành hai nửa trái – phải đối xứng.
    ![obitrap](image-1.png)
        Chuyển động của ion: khi ion bay vào khe hở giữa lõi con suốt và vỏ thùng, lực hút tĩnh điện giữ cho ion quay vòng tròn quanh lõi con suốt (giống như vệ tinh quay quanh Trái Đất), đồng thời nhờ hình dáng phình ở giữa - thon ở hai đầu của con suốt mà ion bị đẩy trượt qua trượt lại dọc theo chiều dài của nó như một con lắc. Tần số dao động qua lại chỉ phụ thuộc vào m/z: $\omega = \sqrt{\frac{k}{m/z}}$ với k là hằng số do hình dạng và điện áp của điện cực quyết định. Ion càng nặng thì dao động càng chậm. Ví dụ, ion có m/z 1600 dao động với tần số đúng bằng một nửa ion có m/z 400, vì $ \sqrt{1600/400} = 2 $.

        Khi ion đi ngang qua mỗi nửa của điện cực ngoài, chúng cảm ứng một dòng điện rất nhỏ, gọi là image current. Ion không chạm vào gì cả. Máy ghi tín hiệu này trong vài chục đến vài trăm mili giây. Biến đổi Fourier (FFT, như trong xử lý tín hiệu) tách tín hiệu thành các tần số. Mỗi tần số cho một giá trị m/z, mỗi biên độ cho một cường độ. Chữ "FTMS" trong tiêu đề phổ nghĩa là phổ này được đo bằng bộ phân tích dùng biến đổi Fourier, ở đây là Orbitrap.

        Lưu ý: ghi tín hiệu lâu hơn thì peak sắc hơn (độ phân giải cao hơn. Do máy sẽ thu được nhiều vòng dao động của ion hơn. Nhờ đó, biến đổi Fourier (FFT) tính toán tần số cực kỳ chính xác, giúp tách bạch rõ ràng hai ion có khối lượng gần như giống hệt nhau - tạo ra các đỉnh/peak nhọn, sắc nét), nhưng mỗi giây đo được ít phổ hơn.

    - Bộ phân tích thời gian bay (TOF): mọi ion được tăng tốc qua cùng một điện thế V, nên mỗi ion nhận cùng một năng lượng trên mỗi điện tích: \( qV = \tfrac{1}{2} m v^2 \). Giải ra vận tốc: \( v = \sqrt{2qV/m} \). Sau đó ion bay dọc một ống không có điện trường, dài L, và máy đo thời điểm chúng đến detector: \( t = L/v \).

8. Detector: hai cách đếm ion

    - Nhân electron (electron multiplier) và microchannel plate (MCP): dùng trong máy TOF và bẫy ion. Một ion đập vào bề mặt và làm bật ra vài electron. Các electron này đập vào bề mặt kế tiếp và bật ra thêm electron, cứ thế qua nhiều tầng. Ví dụ như trong hình một ion đi vào cho khoảng $10^6$ electron đi ra. Bộ số hoá chuyển dòng điện này thành số.
    ![detector](image-2.png)
    Khi quá nhiều ion đến cùng lúc, detector hoặc bộ số hoá bị bão hoà. Đó là phần trần trên của đường đáp ứng hình chữ S.

    - Image current: dùng trong Orbitrap.Ở cách trên, ion phải đâm sầm vào bề mặt detector để tạo tín hiệu, nghĩa là đo xong ion đó mất luôn. Còn trong Orbitrap, ion mang điện tích chỉ bay lướt qua lại sát hai nửa vỏ thùng kim loại mà không hề chạm vào thành. Giống như khi đưa một thanh nam châm chuyển động qua lại gần cuộn dây đồng thì trong dây xuất hiện dòng điện, các đám mây ion mang điện tích chạy qua lại bên trong vỏ thùng cũng "kéo" và "đẩy" các electron trong lớp vỏ kim loại đó, tạo ra một dòng điện cực nhỏ chạy qua dây nối giữa hai nửa vỏ thùng. Dòng điện gián tiếp này chính là image current.

9. Bộ phân tách độ linh động ion: thường nằm ở vị trí trung gian sau khi tạo ion và trước khi phân tích khối lượng m/z.
    - Ion mobility (độ linh động của ion) là khả năng di chuyển nhanh hay chậm của một ion xuyên qua một môi trường khí dưới tác dụng của điện trường, phụ thuộc trực tiếp vào kích thước và hình dạng không gian của ion đó. Điện trường cho tốc độ, còn khí cho lực cản, và cùng m/z có thể có ion mobility khác nhau. Độ linh động liên quan đến tiết diện va chạm, CCS (collision cross section), tức kích thước và hình dạng trên mỗi điện tích. Mobility tỉ lệ nghịch với CCS. Có 2 loại như sau:
        - TIMS (trong timsTOF của Bruker): một dòng khí đẩy ion về phía trước, còn một điện trường đẩy chúng ngược lại. Mỗi ion dừng ở vị trí hai lực cân bằng, và ion cồng kềnh hơn bị dòng khí đẩy mạnh hơn. Sau đó điện trường được hạ dần, và các ion rời khỏi bộ phận này theo thứ tự độ linh động (mobility).

            Khí đệm sẽ hoạt động ở vùng áp suất thấp (khoảng vài mbar, tức là chân không thô - không phải chân không cao như trong ống TOF). Dòng khí Nitơ thổi liên tục từ trước ra sau đóng vai trò là lực đẩy vật lý, đẩy các ion tiến tới để đối đầu với lực cản của điện trường. TIMS thêm một chiều thứ tư cho mỗi peptide: m/z, RT, cường độ và CCS. TIMS đóng vai trò như một chiều phân tách bổ sung nằm giữa nguồn ion hóa (ion source) và bộ phân tích khối (ở đây là TOF), giúp phân loại toàn bộ các ion theo kích thước trước khi đưa vào đo khối lượng.


        - FAIMS (thiết bị gắn thêm cho Orbitrap): điện trường mạnh và yếu luân phiên đẩy ion sang ngang. Một "điện áp bù" (compensation voltage, CV) chọn ion nào được đi qua, nên FAIMS hoạt động như một bộ lọc theo độ linh động. Nó xuất hiện dưới dạng "cv=" trong tiêu đề phổ của Thermo. Theo Shuken, FAIMS giảm khả năng bẻ vỡ cùng lúc nhiều precursor khác nhau.

            Khí đệm oạt động ngay tại áp suất khí quyển (nằm bên ngoài cửa hút chân không của Orbitrap). Khí mang (thường là Nitơ) dẫn ion đi qua khe hẹp giữa hai bản cực. Tại đây, các phân tử khí tạo ra lực cản va chạm liên tục, khiến các ion có kích thước/hình dạng khác nhau phản ứng khác nhau trước sự thay đổi của điện trường mạnh và yếu. Khác với TIMS gom và thả tất cả ion, FAIMS gắn ngay phía trước cổng vào của máy khối phổ (như Orbitrap) để lọc bỏ ion nhiễu và chỉ cho phép nhóm ion mục tiêu đi qua tại một thời điểm.

10. Đặc tính của máy: độ phân giải thường được định nghĩa qua độ rộng của peak ở một độ cao nhất định, phổ biến nhất là ở 50% chiều cao (FWHM, full width at half maximum). Độ phân giải tốt quan trọng cho cả nhận diện lẫn định lượng. Thường người ta viết độ phân giải là \( R = (m/z) / \Delta(m/z) \), với \( \Delta(m/z) \) là FWHM. Ví dụ ở m/z 400:

    | Độ phân giải R | Độ rộng peak ở m/z 400 |
    | --- | --- |
    | 120.000 | khoảng 0,0033 Th |
    | 30.000 | khoảng 0,013 Th |
    | 15.000 | khoảng 0,027 Th |

    Các peak đồng vị của một ion 3+ cách nhau khoảng 0.33 Th (bài 1). Ở mọi mức độ phân giải trong bảng, các peak này tách nhau rõ ràng. Máy độ phân giải thấp thì có thể không tách được chúng, và chỉ thấy một khối lớn.

# **2. Cách máy hoạt động**

Lấy Q Exactive làm ví dụ (Hình 5 của Shuken). Đây là một chu kỳ DDA (data-dependent acquisition):

1. MS1: quadrupole mở rộng (ví dụ 400-1600 Th). Ion được gom trong C-trap rồi bơm vào Orbitrap để đo m/z và cường độ của mọi peptide nguyên vẹn đang ra khỏi cột.
2. Chọn precursor: máy chọn các peak mạnh nhất trong MS1. Nó kiểm tra các peak đồng vị bên cạnh, cách nhau 1/z, để đoán điện tích và xem peak có giống peptide không. Ion 1+ thường bị bỏ qua, vì nhiều chất nhiễm có điện tích +1, và bẻ vỡ peptide 1+ thường ít thông tin.
3. MS2: với mỗi precursor được chọn, quadrupole cô lập một cửa sổ hẹp. Ion được gom lại, bẻ vỡ trong buồng HCD, rồi các mảnh được đo trong Orbitrap.
4. Lặp lại. một MS1 mất 50 ms và kích hoạt 10 MS2, mỗi phổ mất 200 ms. Cả chu kỳ mất khoảng 50 + 10*200 = 2.050 ms, tức khoảng 2 giây. Chu kỳ lặp lại hàng trăm đến hàng nghìn lần trong một gradient. 1 DDA tạo khoảng 30.000-60.000 phổ mỗi giờ.

Một peptide chỉ ra khỏi cột trong vài giây. Để dựng lại đỉnh sắc ký của nó cho định lượng, cần tối thiểu 6, lý tưởng là 9 điểm đo trên mỗi đỉnh

Đọc thông tin máy trong file raw: mỗi file raw chứa sẵn instrument method, tức toàn bộ cài đặt của lần chạy. Ví dụ, trong phần mềm Thermo FreeStyle, cửa sổ "Instrument Method" có hai tab, một cho hệ LC ("Thermo EASY-nLC") và một cho máy MS ("Q Exactive HF-X – Orbitrap MS"). Tab LC liệt kê thể tích hút mẫu, tốc độ dòng, áp suất tối đa và gradient. Mỗi phổ còn có một dòng tiêu đề (scan header) chứa thông tin cài đặt.

# **3. Các dòng máy trên PRIDE**

(Mục này cần kiểm chứng thêm). Mỗi dòng máy là một chuỗi các bộ phận ở mục 2:

```
Q Exactive / Exploris : ESI → quadrupole → C-trap + HCD → Orbitrap
Orbitrap Tribrid      : ESI → quadrupole → C-trap/HCD → Orbitrap + bẫy ion tuyến tính
LTQ Orbitrap (cũ)     : ESI → bẫy ion tuyến tính → Orbitrap
Orbitrap Astral       : ESI → quadrupole → Orbitrap (MS1) + Astral (MS2)
timsTOF               : ESI → TIMS → quadrupole → buồng va chạm → TOF → MCP
TripleTOF / ZenoTOF   : ESI → quadrupole → buồng va chạm → TOF
Triple quadrupole     : ESI → Q1 (chọn precursor) → q2 (bẻ vỡ) → Q3 (chọn mảnh)
```

| Dòng máy | Đặc điểm chính | Điều cần chú ý khi gộp dữ liệu |
| --- | --- | --- |
| **Q Exactive, Exploris (Thermo)** | Cả MS1 và MS2 đều đo trong Orbitrap, độ phân giải cao. Một trong những máy phổ biến nhất trên PRIDE. | Trần tín hiệu do AGC target quyết định; cường độ được chia cho injection time. |
| **Orbitrap Tribrid: Fusion, Lumos, Eclipse (Thermo)** | Ba loại bộ phân tích: quadrupole, Orbitrap và bẫy ion tuyến tính. Bẫy ion đo MS2 nhanh với độ phân giải thấp. Có thể bẻ vỡ hai lần (MS3), dùng cho TMT để giảm nén tỉ lệ (SPS-MS3). | Kiểm tra MS2 đo trong Orbitrap hay bẫy ion, và TMT định lượng ở MS2 hay MS3. |
| **LTQ Orbitrap cũ: Velos, Elite** | Bẫy ion tuyến tính đặt trước Orbitrap. MS2 thường đo trong bẫy ion bằng CID, độ phân giải thấp. Gặp trong các project cũ trên PRIDE. | Độ sâu thấp hơn và cách bẻ vỡ khác, nên ít protein hơn và nhận diện các peptide khác. |
| **Orbitrap Astral (Thermo, mới nhất)** | Orbitrap đo MS1, bộ phân tích Astral đo MS2 với tốc độ 200 phổ mỗi giây và detector có dải động cao. Cho phép DIA cửa sổ hẹp 2 Th; hơn 11.000 protein trong 45 phút chạy. File mỗi lần chạy 10–20 GB, tới 1 TB mỗi ngày. | Sâu hơn nhiều so với máy cũ, nên nhiều protein chỉ có trong dữ liệu Astral. Dữ liệu lớn là thách thức tính toán. |
| **timsTOF (Bruker)** | Quadrupole được đồng bộ với ion rời khỏi TIMS, nên nhiều precursor được bẻ vỡ trong mỗi lần quét mobility (PASEF). Hơn 5.000 protein trong gradient 20 phút với diaPASEF. | Detector kiểu TOF có thể bão hoà; chiều mobility cần phần mềm chuyên dụng như DIA-NN. |
| **TripleTOF, ZenoTOF (SCIEX)** | Nơi DIA kiểu SWATH ra đời. ZenoTOF thêm một bẫy nhỏ ("Zeno trap") trước TOF để ít lãng phí ion hơn. | Phổ biến trong các bộ dữ liệu DIA cũ, cửa sổ rộng nên nhiễu chéo nhiều hơn. |
| **Triple quadrupole (nhiều hãng)** | Không đo phổ đầy đủ, chỉ đo một danh sách cặp precursor–mảnh (transition). Dùng cho targeted SRM, theo dõi hơn 100 protein mỗi lần chạy. | Thường không nên gộp với dữ liệu quét rộng. |

Tổng hợp các ảnh hưởng ở trên theo từng bộ phận:

| Bộ phận hoặc cài đặt | Ảnh hưởng đến dữ liệu |
| --- | --- |
| Cột và gradient LC | RT khác nhau giữa các phòng thí nghiệm; độ sâu phụ thuộc độ dài gradient |
| Nguồn ion ESI | Cường độ phụ thuộc khả năng ion hoá của từng peptide; peptide cạnh tranh điện tích |
| Cửa sổ cô lập của quadrupole | Cửa sổ rộng làm phổ MS2 lẫn tạp, gây nén tỉ lệ với TMT |
| Cách bẻ vỡ (HCD, CID, ETD) | Nhận diện các tập peptide khác nhau |
| Nơi đo MS2 (Orbitrap, bẫy ion, TOF, Astral) | Độ phân giải và độ sâu khác nhau |
| Detector (nhân electron hay image current) | Trần và sàn tín hiệu khác nhau, nên mức nén khác nhau |
| AGC và injection time (Orbitrap) | Quyết định trần tín hiệu; cường độ được chuẩn hoá theo injection time |
| Ion mobility (FAIMS, TIMS) | Thêm một chiều tách; FAIMS chỉ cho các CV đã chọn đi qua |
| DDA và dynamic exclusion | Peptide ít bị bỏ sót; giá trị thiếu khác nhau giữa các lần chạy |

- **Cách thu dữ liệu:** DDA, DIA (kèm sơ đồ cửa sổ) hay PRM.
- **Nơi đo MS2:** Orbitrap, bẫy ion, TOF hay Astral.
- **Cách bẻ vỡ và năng lượng va chạm**
- **Ion mobility:** không có, FAIMS (kèm các CV) hay TIMS.
- **Kiểu định lượng:** LFQ, TMT ở MS2 hay MS3, SILAC, hay DIA.
- **Riêng Orbitrap:** độ phân giải, AGC target và maximum injection time. Các thông tin này đọc được từ instrument method trong file raw.