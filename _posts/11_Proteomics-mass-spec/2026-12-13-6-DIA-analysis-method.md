---
layout: post
title: "DIA: các chiến lược phân tích dữ liệu, phần mềm và thư viện phổ"
status: ongoing
categories: biology
author: exma23
---
# **Tổng quan**

Bài 5 mô tả cách máy thu dữ liệu DIA: mỗi chu kỳ, máy bẻ vỡ cùng lúc mọi precursor trong từng cửa sổ m/z. Kết quả là phổ MS2 "lai" (chimeric): một phổ chứa mảnh của nhiều peptide chồng lên nhau. Các công cụ tìm kiếm của DDA (bài 4) giả định mỗi phổ MS2 đến từ một precursor, nên không áp dụng trực tiếp được.

Bài này trả lời câu hỏi: làm sao tách được phổ lai đó để biết peptide nào có trong mẫu, và mỗi peptide có bao nhiêu? Bài đi theo phần phân tích dữ liệu của Lou và Shui (2024):

1. Năm chiến lược phân tích (mục 2).
2. Hai cách gom tín hiệu: spectrum-first và chromatogram-first (mục 3).
3. Các phần mềm cụ thể, xếp theo chiến lược (mục 4).
4. Thư viện phổ, nguồn thông tin tiên nghiệm quan trọng nhất của DIA (mục 5).
5. Chấm điểm, FDR, PTM và định lượng (mục 6).
6. Các bộ dữ liệu benchmark để đánh giá quy trình (mục 7).

*Nguồn: Lou & Shui (2024), mục "Strategies for DIA data analysis".*

# **1. Vấn đề cốt lõi và manh mối then chốt**

**Vấn đề.** Giả sử một cửa sổ 25 m/z chứa mười precursor. Phổ MS2 của cửa sổ đó chứa mảnh của cả mười. Nhìn một phổ riêng lẻ, không thể biết mảnh nào thuộc precursor nào.

**Manh mối then chốt là thời gian.** Mọi mảnh của cùng một peptide được sinh ra từ cùng một precursor. Khi peptide đó ra khỏi cột, tất cả các mảnh của nó cùng tăng rồi cùng giảm. Nếu vẽ cường độ của từng mảnh theo thời gian (XIC, bài 2), các mảnh cùng peptide sẽ có hình dạng đỉnh giống nhau và đỉnh ở cùng thời điểm. Module 4 (slide 18) mô tả việc nhận diện trong DIA là "sự chồng khớp của các đỉnh sắc ký của mảnh".

**Ví dụ tính tay.** Ba mảnh được đo qua năm chu kỳ liên tiếp:

| Chu kỳ | 1 | 2 | 3 | 4 | 5 |
| --- | --- | --- | --- | --- | --- |
| Mảnh a | 0 | 2 | 8 | 4 | 1 |
| Mảnh b | 0 | 1 | 4 | 2 | 0,5 |
| Mảnh c | 5 | 4 | 1 | 0 | 0 |

- Mảnh b luôn bằng một nửa mảnh a. Hệ số tương quan Pearson giữa a và b là 1,0, nên nhiều khả năng a và b thuộc cùng một peptide.
- Mảnh c đạt đỉnh sớm hơn và giảm khi a đang tăng. Hệ số tương quan giữa a và c là khoảng −0,47, nên c nhiều khả năng thuộc một peptide khác.

Gần như mọi phương pháp dưới đây đều khai thác manh mối này theo cách này hay cách khác.

*Nguồn: Module 4, slide 16 và 18. Ví dụ và hệ số tương quan là của mình, đã tính bằng code.*

# **2. Năm chiến lược phân tích**

Lou và Shui chia các phương pháp thành năm chiến lược (Hình 4A):

| Chiến lược | Đầu vào chính | Ý tưởng |
| --- | --- | --- |
| 1. Tái dựng phổ (spectra reconstruction) | Dữ liệu DIA thô | Gom các tín hiệu có liên quan để tạo phổ "giả DDA", rồi dùng công cụ của DDA |
| 2. Tìm kiếm theo trình tự (sequence-based search) | Danh sách trình tự peptide | Tìm thẳng phổ DIA lai với cơ sở dữ liệu trình tự |
| 3. Tìm kiếm theo thư viện (library-based search) | Thư viện phổ | Chỉ tìm các precursor có trong thư viện, dùng thông tin tiên nghiệm về chúng |
| 4. De novo sequencing | Mô hình | Đọc trình tự trực tiếp từ phổ, không cần cơ sở dữ liệu |
| 5. Không qua giải trình tự (sequencing-independent) | Mô hình | Dự đoán thẳng kiểu hình của mẫu từ dữ liệu thô |

## 2.1. Tái dựng phổ

Tái dựng phổ gom các tín hiệu mảnh có liên quan với nhau, hoặc ghép cặp tín hiệu precursor với tín hiệu mảnh. Các tín hiệu này được trích ra để tạo phổ MS2 mới đã được tách, có hoặc không có thông tin m/z của precursor. Kết quả thường gọi là phổ "giả DDA" (DDA-like pseudo spectra). Ví dụ phần mềm: DeMux, DIA-Umpire.

Ưu điểm: khi có m/z của precursor, ta dùng lại được mọi phương pháp đã phát triển tốt cho DDA, như open search hay de novo (bài 7).

## 2.2. Tìm kiếm theo trình tự

Đây là cách mà SEQUEST, pFind, MSFragger dùng cho DDA. Với DIA, cách này từng được dùng thời kỳ đầu, và gần đây được quan tâm trở lại. Nó còn gọi là **tìm kiếm trực tiếp (direct search)**. Ví dụ: PECAN, DIAmeter, MSFragger-DIA.

Đặc điểm: tìm thẳng phổ DIA chưa tách với cơ sở dữ liệu trình tự peptide, không phụ thuộc nhiều vào thông tin tiên nghiệm hay tiền xử lý phổ. Tuy vậy, nó vẫn có thể dùng thêm mẫu hình bẻ vỡ, retention time, hoặc một danh sách peptide mục tiêu để tăng độ chính xác và độ nhạy.

## 2.3. Tìm kiếm theo thư viện

Đây là chiến lược phổ biến nhất. Nó đưa thông tin tiên nghiệm vào ngay từ đầu. Việc tìm kiếm bị giới hạn trong danh sách precursor có trong thư viện. Thông tin tiên nghiệm có thể gồm:

- Mẫu hình bẻ vỡ: mảnh nào xuất hiện và cường độ tương đối của chúng.
- Retention time của peptide.
- Độ linh động (ion mobility) của precursor.
- Khả năng được phát hiện của peptide, ví dụ hiệu suất ion hoá và hiệu suất truyền ion.

Phần lớn công cụ DIA hiện nay thuộc nhóm này, như OpenSWATH, Skyline và DIA-NN.

## 2.4. De novo sequencing

De novo đặc biệt có giá trị cho các bài toán như nhận diện immunopeptide, và đã được nghiên cứu nhiều với DDA. Với DIA, khó khăn đặc biệt là không có ràng buộc rõ ràng về khối lượng precursor khi đọc trình tự từ phổ MS2: một phổ chứa mảnh của nhiều precursor, nên không biết tổng khối lượng của peptide cần tìm.

Về nguyên tắc, de novo dùng được cho DIA khi phổ đã được tách bằng tái dựng phổ, hoặc khi dữ liệu thu bằng cửa sổ hẹp giống DDA. Một cách khác là DeepNovo-DIA: công cụ chuyên cho de novo trên dữ liệu DIA, dựa vào phát hiện đặc trưng và xác định các cặp precursor–mảnh tiềm năng, không cần tái dựng phổ.

## 2.5. Không qua giải trình tự

Mọi công cụ ở trên đều trả về phổ đã tách, hoặc trình tự peptide và protein. Một hướng khác bỏ qua bước giải trình tự:

- Năm 2012, compareMS2 dựng cây phát sinh loài bằng cách tính độ giống nhau giữa các phổ từ dữ liệu DDA thô của mẫu nhiều loài, dùng làm ma trận khoảng cách. Cách này có thể tránh sai lệch do chú thích trình tự.
- Năm 2020 và 2021, DIA tensor và mstc mở rộng ý tưởng này sang DIA. Cả hai xây dựng mô hình end-to-end: đầu vào là dữ liệu MS thô, đầu ra là kiểu hình của mẫu, ví dụ tình trạng bệnh.

Với người học CS, đây là bài toán học có giám sát quen thuộc, với dữ liệu thô làm đặc trưng đầu vào.

*Nguồn: Lou & Shui (2024), mục "Strategies for DIA data analysis", Bảng 1 và Hình 4A. Giải thích "không biết tổng khối lượng của peptide cần tìm" và liên hệ với học có giám sát là của mình.*

# **3. Spectrum-first và chromatogram-first**

Với tìm kiếm theo thư viện, có hai cách dùng thông tin sắc ký, khác nhau ở bước nào thông tin này được dùng (Hình 4B).

**Spectrum-first (phổ trước).** Đơn vị cơ bản là **SSM (spectrum-spectrum match)**: so khớp một phổ MS2 đo được với một phổ trong thư viện. Các mảnh của một precursor trong thư viện được xem như một khối, có thể biểu diễn thành một vector. Lặp lại phép so khớp ở mọi phổ dọc trục thời gian, ta có một "đường điểm SSM" cho mỗi precursor, cho biết chất lượng khớp theo thời gian.

**Chromatogram-first (sắc ký trước).** Đơn vị cơ bản là từng mảnh riêng lẻ. Bước đầu tiên là dựng XIC cho từng mảnh. Sau đó tìm tổ hợp tốt nhất của các vết đỉnh để tạo thành **nhóm đỉnh (peak group)** cho mỗi precursor.

| | Spectrum-first | Chromatogram-first |
| --- | --- | --- |
| Đơn vị ban đầu | Cả phổ (SSM) | Từng mảnh (XIC) |
| Cách chọn | Lọc SSM trước, chọn SSM tốt nhất làm "hạt giống", rồi dựng XIC từ các phổ lân cận | Tìm tổ hợp vết đỉnh tốt nhất để tạo nhóm đỉnh |
| Vai trò của chất lượng khớp một phổ | Rất quan trọng | Chỉ là một thành phần trong các điểm phụ |
| Dùng cho | Tìm kiếm theo thư viện, và gần như mọi tìm kiếm theo trình tự | Tìm kiếm theo thư viện |

Vì dựng XIC là bước then chốt trong DIA, hầu hết công cụ spectrum-first cũng dựng lại XIC của mảnh từ một hạt giống trong đường SSM, bằng cách tích hợp các phổ lân cận. Bài báo gọi cách này là "chromatogram-delayed".

**Vì sao tìm kiếm theo trình tự gần như luôn dùng spectrum-first?** Theo bài báo, lý do có thể là thách thức về phần cứng khi dựng XIC cho mọi mảnh có thể có, khi không có thư viện để giới hạn số mảnh hay khoảng retention time cần trích. Với dữ liệu có ion mobility (LC-IMS-MS/MS), có thể định nghĩa một cách tương tự gọi là "trace-first".

**Quan hệ với khái niệm peptide-centric.** Nhiều tài liệu gọi các công cụ này là "peptide-centric". Cách phân loại spectrum-first và chromatogram-first bổ sung cho khái niệm đó:

- OpenSWATH, vốn được xếp là peptide-centric, cũng là chromatogram-first. Nó dựng các nhóm đỉnh tiềm năng từ các đỉnh cường độ cao ở bước dựng XIC ban đầu, chấm điểm từng nhóm đỉnh, rồi huấn luyện một mô hình XGBoost để phân biệt target và decoy.
- PECAN, cũng được xếp là peptide-centric, lại là spectrum-first, vì nó dùng một dạng dot product cải tiến làm điểm sơ bộ.

**Dot product và cosine similarity cho người học CS.** Nếu biểu diễn phổ đo được và phổ thư viện thành hai vector cường độ trên cùng các ô m/z, thì dot product là tổng các tích từng cặp phần tử. Cosine similarity là dot product chia cho tích độ dài hai vector, nên nằm trong khoảng từ 0 đến 1 với cường độ không âm. Giá trị càng gần 1 thì hai phổ càng giống nhau.

*Nguồn: Lou & Shui (2024), mục "Spectrum-first versus chromatogram-first in library-based search" và Hình 4B. Bảng so sánh và giải thích dot product/cosine là cách mình tổng hợp lại.*

# **4. Các phần mềm phân tích DIA**

Bài báo xếp các phần mềm vào bốn lớp. Hầu hết công cụ được liệt kê là mã nguồn mở; các phần mềm thương mại được nói riêng ở cuối mục.

## 4.1. Lớp 1: tái dựng phổ

Quy trình gồm ba bước:

1. **Tiền xử lý và phát hiện đặc trưng:** lần theo các tín hiệu rời rạc trong một dung sai m/z dọc trục thời gian, có hoặc không lọc nhiễu.
2. **Gom nhóm đỉnh ion:** liên kết tín hiệu precursor với tín hiệu mảnh, hoặc hai tín hiệu mảnh với nhau, dựa trên độ giống nhau của vết ion.
3. **Tạo phổ:** trích và gộp tín hiệu thô thành phổ đã tách.

| Phần mềm | Tiền xử lý | Tiêu chí gom nhóm ion | Gán mảnh (theo cách mình đọc Bảng 2) |
| --- | --- | --- | --- |
| Ion accounting | Phát hiện ion bằng tích chập 2D | Thời điểm đỉnh (apex RT) | Một mảnh cho nhiều precursor, gán lại ở bước tìm kiếm |
| ETISEQ | Loại tín hiệu có thể là chất nhiễm | Tương quan Pearson và độ trễ tương quan chéo | Một mảnh cho nhiều precursor; mảnh không khớp gán cho mọi precursor |
| DeMux | Chia ô phổ thô (1,0005 m/z) | Tương quan giữa các ô m/z trong bản đồ phổ MS2, không cần tín hiệu precursor | Bảng không ghi |
| DIA-Umpire | Nội suy và tách thành các đường cong một đỉnh | Tổng khối lượng hai mảnh bằng khối lượng precursor; hoặc thứ hạng tương quan precursor–mảnh và apex RT | Một mảnh cho nhiều precursor |
| Group-DIA | Căn chỉnh phổ giữa các lần chạy | Phân cụm k-means precursor–mảnh | Một mảnh cho một precursor |
| Dear-DIA^XMBD | Mã hoá biểu diễn XIC của mảnh | Phân cụm k-means mảnh, với độ giống XIC do mạng CNN tính | Một mảnh cho một precursor |

Một vài điểm đáng chú ý:

- **DIA-Umpire** là một khung phân tích toàn diện. Nó tạo phổ giả MS2 để tìm kiếm như DDA, rồi tìm kiếm DIA dựa trên kết quả đó. Precursor được dùng làm hạt giống và xếp hạng theo tín hiệu đồng vị trong MS1 hoặc MS2.
- **Group-DIA** dành cho các mẫu có thành phần tương tự. Nó căn chỉnh tín hiệu chung giữa nhiều lần chạy bằng quy hoạch động (dynamic programming), với độ giống phổ làm thước đo.
- **Dear-DIA^XMBD** dùng một variational autoencoder để trích biểu diễn ẩn của XIC mảnh, rồi phân cụm k-means trên không gian ẩn đó theo khoảng cách Euclid.

## 4.2. Lớp 2: theo thư viện và spectrum-first

| Phần mềm | Điểm SSM chính |
| --- | --- |
| FT-ARM | Dot product |
| MSPLIT-DIA | Cosine similarity |
| CsoDIAq | Cosine similarity |
| EncyclopeDIA | Tích của tổng dot product có trọng số tương quan và giai thừa số ion khớp |
| Specter | Hệ số của tổ hợp tuyến tính các phổ thư viện |
| FIGS | Hệ số của tổ hợp tuyến tính các phổ thư viện |

Bảng 3 của bài báo còn có hai cột về việc mỗi công cụ dùng mẫu hình bẻ vỡ và RT từ thư viện. Bản trích văn bản của bảng này bị lệch cột, nên mình không chép lại để tránh sai; bạn nên xem trực tiếp Bảng 3 trong PDF.

- **FT-ARM:** khi đặt mọi cường độ mảnh thư viện bằng 1, đường điểm SSM trở thành đại lượng định lượng, với diện tích dưới đường phản ánh tổng cường độ mảnh.
- **MSPLIT-DIA:** chỉ giữ SSM có cosine cao nhất, để loại các precursor dùng chung quá nhiều mảnh. Điểm cuối của precursor là tích của cosine SSM lớn nhất và độ giống trung bình giữa các cặp mảnh.
- **EncyclopeDIA:** tìm kiếm hai lượt. Lượt đầu chỉ dùng thông tin phổ từ thư viện. Trước lượt hai, nó căn chỉnh RT của thư viện bằng ước lượng mật độ nhân hai chiều (2-D kernel density estimate), kèm mô hình hỗn hợp để phát hiện ngoại lai. Lượt hai thêm điểm RT.
- **Specter:** biểu diễn mỗi phổ MS2 đo được là một **tổ hợp tuyến tính của các phổ thư viện**. Điểm SSM là các hệ số, giải bằng bình phương tối thiểu không âm (NNLS), đúng công cụ đã dùng cho giải chồng ở bài 5. FIGS làm tương tự. Cả hai tách được cả phổ của các peptide đồng phân bị bẻ vỡ cùng lúc, miễn là có thư viện chất lượng cao.

**Ví dụ tính tay cho ý tưởng của Specter.** Hai phổ thư viện trên năm ô m/z: L₁ = [1, 0, 3, 0, 2] và L₂ = [0, 2, 1, 4, 0]. Phổ đo được là E = [2, 1, 6,5, 2, 4]. Giải NNLS cho E ≈ x₁·L₁ + x₂·L₂ được x₁ = 2 và x₂ = 0,5. Nghĩa là phổ đo được gồm hai peptide, peptide 1 đóng góp nhiều gấp bốn lần peptide 2.

So sánh với cosine: cosine giữa E và L₁ là khoảng 0,96, giữa E và L₂ chỉ khoảng 0,44. Nếu chỉ dùng cosine, peptide 2 trông như không khớp, dù nó thật sự có mặt trong phổ. Tổ hợp tuyến tính giữ được cả hai.

```python
import numpy as np
from scipy.optimize import nnls
L1 = np.array([1, 0, 3, 0, 2.]); L2 = np.array([0, 2, 1, 4, 0.])
E = np.array([2, 1, 6.5, 2, 4.])
coef, _ = nnls(np.vstack([L1, L2]).T, E)
print(coef)   # [2.  0.5]
```

## 4.3. Lớp 3: theo thư viện và chromatogram-first

Đây là nhóm đông nhất hiện nay. Chúng có chung quy trình bốn bước:

1. **Nạp thư viện và dữ liệu DIA thô.** Thư viện được tiền xử lý: loại các mảnh không mong muốn và thêm decoy.
2. **Tìm kiếm sơ bộ:** khớp thư viện với dữ liệu để hiệu chỉnh sai số khối lượng và căn chỉnh RT.
3. **Tìm kiếm chính:** dựng XIC cho mọi precursor và mảnh trong thư viện.
4. **Tách XIC thành các đỉnh ứng viên,** gộp thành các nhóm đỉnh để chấm điểm, kiểm soát sai số và định lượng.

| Phần mềm | Đơn vị chấm điểm cơ bản | Mô hình chấm điểm |
| --- | --- | --- |
| Skyline | Nhóm đỉnh | mProphet (bộ phân loại tuyến tính), hoặc Avant-Garde (tổ hợp các điểm phụ với tham số cố định) |
| OpenSWATH | Nhóm đỉnh | PyProphet (XGBoost) |
| DIANA | Nhóm đỉnh | PyProphet (XGBoost) |
| SWATHProphet | Nhóm đỉnh | Bộ phân loại tuyến tính kiểu mProphet |
| DIA-NN | Một đỉnh tốt nhất | Bộ phân loại tuyến tính và mạng nơ-ron kết nối đầy đủ |
| MaxDIA | Nhóm đỉnh | XGBoost |
| DreamDIA^XMBD | XIC thô có độ dài cố định | Mạng nơ-ron LSTM và XGBoost |

- **Skyline:** ban đầu phát triển cho SRM, sau đó được mở rộng cho DIA. Nó hỗ trợ gần như mọi kiểu dữ liệu từ các loại máy và sơ đồ thu khác nhau, có giao diện đồ hoạ và nhiều plug-in.
- **OpenSWATH:** ban đầu phát triển cho SWATH, xây trên nền OpenMS, nay hỗ trợ cả SONAR, diaPASEF và các sơ đồ khác. Kiểm soát sai số ban đầu dùng mProphet, sau chuyển sang PyProphet. PyProphet đưa vào xác suất tiên nghiệm π₀, phản ánh tỉ lệ các mục trong thư viện không phát hiện được, và ước tính sai số ở nhiều mức. Hệ sinh thái OpenSWATH có thêm IPF (chấm điểm PTM), TRIC và DIAlignR (căn chỉnh nhiều lần chạy), Mobi-DIK (hỗ trợ diaPASEF), GproDIA (glycoproteomics).
- **DIANA:** giống OpenSWATH, nhưng có thêm điểm xác suất tỉ số Markov, một thước đo "mềm" về độ giống phổ giữa các đồng vị precursor hoặc các cặp mảnh, dựa trên tỉ lệ cường độ giữa hai XIC.
- **SWATHProphet:** thuộc Trans-Proteomic Pipeline (TPP), tích hợp được với các công cụ TPP khác như ProteinProphet.
- **MaxDIA:** phát hiện đặc trưng và khử đồng vị (deisotoping) cho cả phổ MS1 và MS2. Nhờ vậy tránh được việc một tín hiệu bị dùng lại ở nhiều nhóm đỉnh, đặc biệt với các peptide có trình tự gần giống nhau hoặc khác vị trí PTM. Nó còn có "bootstrap DIA" với sáu giai đoạn "tìm kiếm đầu" để hiệu chỉnh RT, ion mobility của thư viện và khối lượng trong dữ liệu, bằng cả căn chỉnh tuyến tính lẫn phi tuyến.
- **DreamDIA^XMBD:** cho rằng các chỉ số thủ công mà hầu hết công cụ dùng chưa thể hiện hết thông tin trong dữ liệu DIA. Nó đưa thẳng XIC vào mạng nơ-ron để học điểm: với mỗi precursor, trích tổng cộng 170 XIC từ các mảnh và đồng vị.

**DIA-NN chi tiết hơn**, vì đây là công cụ được dùng rộng rãi:

1. **Đơn vị chấm điểm nhỏ nhất là "đỉnh tốt nhất"**, chọn trong mỗi nhóm đỉnh dựa trên tổng tương quan với các đỉnh khác. Hầu hết điểm được tính dựa trên đỉnh này, để tránh sai lệch từ các đỉnh chất lượng kém.
2. **Chấm điểm hai bước.** Bước một dùng các cặp target–decoy để tính hiệu các điểm phụ, rồi dựng một mô hình hồi quy tuyến tính đánh giá chất lượng nhóm đỉnh. Bước hai truyền điểm phụ của nhóm đỉnh lên precursor; điểm phát hiện cuối cùng được học bằng một mạng nơ-ron kết nối đầy đủ, hàm mất mát cross-entropy.
3. **Huấn luyện chỉ một epoch**, để tránh overfitting.
4. **Dùng toàn bộ dữ liệu target và decoy** ở cả hai bước, khác với Percolator và PyProphet vốn chỉ dùng một phần dữ liệu ở mỗi vòng huấn luyện.

## 4.4. Lớp 4: theo trình tự và spectrum-first

Khi tìm kiếm theo trình tự, không có cường độ mảnh từ thư viện để dẫn hướng. Điểm SSM vì thế dễ bị ảnh hưởng bởi các mảnh có m/z trùng nhau giữa nhiều peptide.

| Phần mềm | Điểm SSM chính | Giới hạn khi khớp | Giảm trọng số mảnh phổ biến |
| --- | --- | --- | --- |
| PECAN | Dot product trừ điểm nền | — | Có |
| MSFragger-DIA | Hyperscore của MSFragger | Số PSM tối đa mỗi phổ; ưu tiên tín hiệu của PSM điểm cao | — |
| DIAmeter | XCorr | Số PSM tối đa cho mỗi điện tích mỗi phổ; loại PSM dựa trên điểm phụ so với PSM có điểm chính cao nhất | — |

- **PECAN:** dùng cả danh sách peptide mục tiêu và danh sách peptide nền. Cường độ các mảnh lý thuyết được chia cho số ion có m/z tương tự, để giảm ảnh hưởng của các mảnh hay gặp. Decoy được tạo từ danh sách nền để ước tính điểm nền cho mỗi cửa sổ cô lập. Điểm SSM cuối cùng là trung bình các điểm đã trừ nền trong một đoạn vết. FDR được ước tính bằng Percolator.
- **MSFragger-DIA:** khử đồng vị và tìm kiếm sơ bộ để hiệu chỉnh khối lượng, rồi tìm kiếm đầy đủ để có SSM mà chưa dùng thông tin sắc ký. Sau đó dựng XIC để lọc các ion không hợp lệ, loại các mảnh có RT bất thường so với apex RT trung vị. Để xử lý mảnh dùng chung, nó dùng chiến lược tham lam: gán mọi mảnh có thể cho mỗi precursor, rồi dùng phổ còn lại (đã bỏ tín hiệu đã khớp) cho precursor tiếp theo, theo thứ tự hyperscore giảm dần. Kết quả được xử lý tiếp trong quy trình FragPipe: MSBooster, Percolator/PeptideProphet, ProteinProphet, Philosopher, và EasyPQP để tạo thư viện.
- **DIAmeter:** mặc định giữ năm precursor cho mỗi điện tích từ 1 đến 5 trong mỗi phổ, xếp theo XCorr. Percolator được dùng để huấn luyện mô hình phân biệt, không giới hạn một PSM mỗi phổ.

Một số công cụ vốn được phát triển cho phổ lai trong DDA cũng có tiềm năng với DIA, như ProbIDtree, và Open-pFind (vừa xử lý phổ lai, vừa open search) đã được dùng thử với DIA cửa sổ hẹp.

## 4.5. Phần mềm thương mại

Phần mềm thương mại thường có giao diện thân thiện, quy trình gọn và các chức năng phụ để xem phổ và phân tích tiếp. Gồm phần mềm của hãng máy (PLGS của Waters, PeakView của SCIEX, ProteoScape của Bruker) và của các công ty tin sinh học (Spectronaut của Biognosys, PEAKS của Bioinformatics Solutions, Scaffold DIA của Proteome Software).

- **Spectronaut** được dùng rộng rãi. Nó có quy trình directDIA (không cần thư viện) từ phiên bản 11, chấm điểm vị trí PTM từ phiên bản 13, và nhiều hỗ trợ học máy trong các bản gần đây.
- **PEAKS** có module tìm kiếm theo trình tự cho DIA từ phiên bản X (2018), module thư viện từ Xplus, và có de novo cho DIA nhờ DeepNovo-DIA.

Module 4 (slide 42–47) so sánh bốn công cụ phổ biến:

| Công cụ | Giấy phép | Thư viện | Giao diện |
| --- | --- | --- | --- |
| Spectronaut | Thương mại | Không cần thư viện (directDIA) hoặc thư viện DDA | Có, xem và sửa tay việc trích đỉnh; có thống kê, heatmap, PCA, volcano plot |
| EncyclopeDIA | Mã nguồn mở | Thư viện GPF | Dòng lệnh, không có hiển thị (Scaffold DIA là bản thương mại có giao diện) |
| Skyline | Mã nguồn mở | Không cần thư viện (qua DIA-Umpire) hoặc thư viện DDA | Có, xem được tín hiệu |
| DIA-NN | Miễn phí nhưng không mã nguồn mở | Thư viện dự đoán hoặc GPF | Có giao diện, nhưng không hiển thị tín hiệu |

*Nguồn: Lou & Shui (2024), mục "Software tools for DIA data analysis", Bảng 1–5; Module 4, slide 32–33, 42–47. Ví dụ tổ hợp tuyến tính, so sánh với cosine và đoạn code là của mình, đã chạy thử.*

# **5. Thư viện phổ**

## 5.1. Thư viện chứa gì

Một thư viện có hai loại thông tin:

1. **Danh sách precursor:** định nghĩa không gian tìm kiếm tối đa, giới hạn việc phát hiện đặc trưng và chấm điểm nhóm đỉnh.
2. **Thuộc tính của precursor:** mẫu hình bẻ vỡ, retention time và ion mobility, cần cho việc trích tín hiệu và đánh giá độ khớp phổ.

| Thuộc tính | Vai trò | Độ ổn định |
| --- | --- | --- |
| Mẫu hình bẻ vỡ | Giới hạn mảnh nào được trích, và cho cường độ tương đối để chấm điểm | Khá ổn định với cùng cài đặt máy; thay đổi giữa các nền tảng và cách bẻ vỡ |
| Retention time | Giới hạn khoảng thời gian trích tín hiệu | Kém ổn định hơn, do máy dao động |
| Ion mobility | Thêm một chiều để trích tín hiệu | Rất ổn định trong cùng một bộ phân tích như TIMS; thường chuyển được giữa các thí nghiệm |

## 5.2. Căn chỉnh retention time bằng iRT

Vì RT thay đổi giữa các lần chạy, người ta dùng **indexed RT (iRT)**: một thang thời gian chuẩn. Nó được xác định bằng peptide tổng hợp thêm vào mẫu, như Biognosys iRT hoặc PROCAL, hoặc bằng các peptide nội sinh phổ biến như CiRT. RT cũng có thể được hiệu chỉnh dựa trên các peptide có điểm cao từ một lượt tìm kiếm sơ bộ, không cần peptide iRT (cách MaxDIA và DIA-NN làm).

**Ví dụ tính tay.** Ba peptide chuẩn có iRT lần lượt là 0, 50, 100. Trong một lần chạy, chúng ra khỏi cột ở 10,2; 25,1 và 40,3 phút. Fit một đường thẳng iRT = a × RT + b, được a ≈ 3,32 và b ≈ −33,7. Một peptide ra khỏi cột ở phút 30 sẽ có iRT ≈ 3,32 × 30 − 33,7 ≈ 65,9. Giá trị iRT này so sánh được giữa các lần chạy và giữa các phòng thí nghiệm, còn RT thô thì không.

## 5.3. Tạo thư viện

Thư viện có thể được tạo từ dữ liệu MS thực nghiệm, từ dự đoán tính toán, hoặc kết hợp cả hai.

**Thực nghiệm:**

- Phân đoạn offline rồi chạy DDA: cho độ phủ sâu, nhưng tốn nhiều mẫu.
- DIA cửa sổ hẹp: rẻ hơn, nhưng phủ kém sâu hơn. Module 4 (slide 36–39) mô tả thư viện GPF (gas phase fractionation): sáu lần tiêm một mẫu gộp, mỗi lần phủ một dải m/z khác nhau với cửa sổ 2 Th.
- Dữ liệu từ hai cách trên cũng phù hợp để tinh chỉnh các mô hình dự đoán.

**Thư viện công khai:** dữ liệu tích luỹ từ nhiều nghiên cứu đã tạo ra các thư viện lớn cho các sinh vật mô hình, lưu ở các cơ sở dữ liệu như SWATHAtlas. Module 4 (slide 40) nêu ví dụ DPHL v.2, một thư viện toàn người với hơn 14.000 protein.

**Bắt đầu chỉ với danh sách peptide.** Có hai cách:

1. **Quy trình hai bước:** tạo thư viện trước bằng tìm kiếm DDA trên phổ tái dựng, hoặc tìm kiếm DIA theo trình tự; rồi tìm kiếm theo thư viện để trích và định lượng peptide. Ví dụ: DIA-Umpire/MSFragger/DIA-Umpire, PECAN/Skyline, MSFragger-DIA/DIA-NN.
2. **Một bước:** dự đoán thư viện từ danh sách peptide và tìm kiếm trực tiếp trên dữ liệu DIA.

**Tối ưu thư viện bằng chính dữ liệu DIA:** dựng lại thư viện từ dữ liệu DIA, hoặc tinh chỉnh mô hình dự đoán để sửa các precursor không khớp hay các thuộc tính bị lệch. Ví dụ, thư viện từ tái dựng phổ có thể dùng để tinh chỉnh mô hình và mở rộng thư viện, hoặc gộp hai thư viện từ hai nguồn khác nhau. Kết quả tìm kiếm từ một hoặc nhiều thư viện cũng có thể gộp lại thành một thư viện lai tự tối ưu.

**Dự đoán bằng học sâu.** Hầu hết cách tạo thư viện trên phụ thuộc nhiều vào độ chính xác của dự đoán. Nhờ học sâu, việc dự đoán mẫu hình bẻ vỡ, RT, khả năng được phát hiện và khả năng bị cắt của peptide đã cải thiện đáng kể. Các dự đoán này nay được dùng thường xuyên để nhận diện peptide có và không có biến đổi, trong cả DIA lẫn DDA.

So sánh bốn loại thư viện theo Module 4 (slide 40):

| | Thư viện DDA | Thư viện dự đoán | Thư viện GPF | Thư viện công khai |
| --- | --- | --- | --- | --- |
| Loại thông tin | Thực nghiệm | Dự đoán | Thực nghiệm | Thực nghiệm |
| Kích thước | Vừa | Lớn | Vừa | Vừa |
| Số lần tiêm thêm | Nhiều | Không | Vài lần | Không (từ phòng thí nghiệm khác) |

Module 4 (slide 35) lưu ý hai nhược điểm của thư viện dự đoán: thư viện lớn gây thách thức tính toán, và các mô hình học sâu chưa được huấn luyện cho mọi loại PTM.

*Nguồn: Lou & Shui (2024), mục "Working with libraries in DIA data analysis"; Module 4, slide 34–40. Ví dụ iRT là của mình, đã tính bằng code.*

# **6. Chấm điểm, FDR, PTM và định lượng**

Bài báo chỉ điểm qua các chủ đề này, và dẫn đến các bài tổng quan khác.

**Chấm điểm.** Một hệ thống chấm điểm tốt phải chịu được sự biến động của đầu vào, đặc biệt với DIA, khi một số precursor hoặc mảnh trong thư viện có thể không phát hiện được. Chủ đề gồm: thiết kế điểm phụ, mô hình phân biệt và cách huấn luyện.

**FDR.** Ước tính FDR chính xác là điều kiện để báo cáo kết quả đáng tin. Các chủ đề quan trọng gồm: cài đặt và phân tích lý thuyết của FDR dựa trên cạnh tranh target–decoy (target-decoy competition, TDC), hiệu chỉnh FDR theo nhóm không đồng nhất, và hiệu chuẩn điểm. Ý tưởng target-decoy giống như ở bài 4: decoy là "nhà máy sản xuất kết quả sai", dùng để ước tính số kết quả sai trong target.

**PTM.** Thách thức đang mở là định vị chính xác vị trí PTM trên trình tự peptide. Phân tích PTM gồm: xác suất hoặc điểm định vị, ước tính tỉ lệ định vị sai (false localization rate, FLR), phát hiện biến đổi có khối lượng tuỳ ý, và nhận diện đặc trưng chẩn đoán. Riêng với DIA, các đồng phân vị trí của một peptide biến đổi (cùng trình tự, khác vị trí PTM) thường ra khỏi cột gần nhau và nằm trong cùng cửa sổ. Điều này ảnh hưởng đến cả độ chính xác nhận diện lẫn độ chặt của việc định vị.

**Định lượng.** Hầu hết cách định lượng DIA hiện nay tích phân diện tích đỉnh của precursor và/hoặc mảnh, theo kiểu label-free. Các thách thức còn lại gồm:

- Căn chỉnh nhiều lần chạy.
- Loại nhiễu chéo, sửa và chọn đỉnh.
- Kết hợp tín hiệu MS1 và MS2.
- Suy luận lượng ở mức peptide và protein.

Một hướng đáng chú ý là định lượng dùng nhãn đồng vị kết hợp với DIA, ví dụ plexDIA (dùng mTRAQ) và mDIA (dùng dimethyl). Các phương pháp này đạt độ chính xác và độ đầy đủ cao, đặc biệt trong proteomics đơn bào.

*Nguồn: Lou & Shui (2024), mục "Remaining topics in DIA data analysis" và "DIA benchmark datasets" (plexDIA, mDIA).*

# **7. Bộ dữ liệu benchmark**

**Vì sao cần benchmark.** Các tổ hợp khác nhau giữa máy, sơ đồ thu và phần mềm làm tăng tính linh hoạt, nhưng đôi khi cho kết quả nhận diện và định lượng không nhất quán. Để đánh giá một quy trình DIA, cần mẫu có thành phần và lượng biết trước. Benchmark là "bài kiểm tra có đáp án".

**Ba kiểu thiết kế mẫu:**

| Kiểu | Thiết kế | Ví dụ |
| --- | --- | --- |
| I | Peptide tổng hợp thêm vào nền proteome hoặc dung môi | SWATH-MS Gold Standard (SGS): 422 peptide gắn đồng vị nặng, thêm vào dung môi, dịch cắt của nấm men hoặc HeLa ở nhiều nồng độ pha loãng |
| II | Protein tinh khiết (ví dụ UPS1/2 của Sigma, gồm 48 protein) hoặc hỗn hợp peptide thêm vào nền | UPS1 thêm vào dịch cắt E. coli; UPS2 thêm vào dịch cắt nấm men |
| III | Proteome lai từ nhiều loài | HYE (người, nấm men, E. coli) |

**Ví dụ HYE.** Navarro et al. trộn proteome của người (H), nấm men (Y) và E. coli (E) theo tỉ lệ:

- Mẫu A: H : Y : E = 65 : 30 : 5
- Mẫu B: H : Y : E = 65 : 15 : 20

Vì biết tỉ lệ trộn, ta biết trước đáp án cho mọi peptide khi so sánh A với B:

| Loài | Tỉ lệ A/B | log₂(A/B) |
| --- | --- | --- |
| Người | 65/65 = 1 | 0 |
| Nấm men | 30/15 = 2 | 1 |
| E. coli | 5/20 = 0,25 | −2 |

Một quy trình tốt phải cho ba cụm log₂ tỉ lệ quanh 0, 1 và −2. Nếu cụm E. coli nằm quanh −1,5 thay vì −2, tỉ lệ đang bị nén (bài 1).

Sau HYE ban đầu, nhiều bộ dữ liệu lai khác được tạo ra trên nhiều máy: HYEC (thêm C. elegans) trên QE HF, HY13 trên timsTOF Pro, HYE124 trên timsTOF Pro, HY12 trên ZenoTOF 7600. Năm 2022, bộ HYE124 đầy đủ nhất được tạo ra trên nhiều máy với các sơ đồ thu riêng của từng máy. Gần một nửa các bộ benchmark do nhóm phát triển tạo ra để kiểm chứng phần mềm hoặc phương pháp mới; nửa còn lại chủ yếu do người dùng tạo để so sánh và tối ưu quy trình.

**Kết luận từ các nghiên cứu benchmark trong Module 4 (slide 48–53):**

1. Cửa sổ hẹp tốt hơn cửa sổ rộng: tăng 18% số peptide ở chế độ FASTA (không thư viện) và 5% ở chế độ thư viện. Cửa sổ chồng lấn hoặc hỗn hợp không cải thiện đáng kể.
2. Không nhất thiết cần thư viện DDA: cách không dùng thư viện cho hiệu năng tương đương ở mức protein, và định lượng được nhiều hơn 60% số peptide.
3. Các công cụ cho kết quả khác nhau. DIA-NN, Scaffold-DIA và Spectronaut cho hiệu năng tốt nhất; Scaffold-DIA và Spectronaut có ít giá trị thiếu hơn, có thể do giữ cả nhiễu.
4. Cách không dùng thư viện tốt hơn khi thư viện phổ không đủ đầy đủ, nhưng một thư viện đầy đủ vẫn có lợi cho hầu hết phân tích DIA. DIA-NN cho kết quả tốt nhất về nhận diện, hiệu quả tính toán và khả năng tương thích với nhiều định dạng dữ liệu.

*Nguồn: Lou & Shui (2024), mục "DIA benchmark datasets"; Module 4, slide 48–53. Bảng log₂ tỉ lệ HYE và ví dụ về nén tỉ lệ là của mình, đã tính bằng code.*

# **8. Điều này ảnh hưởng gì đến dữ liệu**

- **Phần mềm và thư viện là một phần của "phương pháp đo".** Theo Module 4, các công cụ khác nhau cho kết quả khác nhau, kể cả số giá trị thiếu. Khi gộp dữ liệu DIA từ PRIDE, nên xử lý lại tất cả bằng cùng một phần mềm, cùng phiên bản và cùng loại thư viện, thay vì ghép bảng kết quả do tác giả công bố.
- **Thư viện quyết định những gì có thể thấy.** Với tìm kiếm theo thư viện, precursor không có trong thư viện sẽ không được báo cáo, giống như protein không có trong FASTA ở bài 4. Thư viện dự đoán từ cùng một FASTA giúp các project dùng cùng một không gian tìm kiếm.
- **Sai số được kiểm soát ở nhiều mức.** PyProphet và DIA-NN ước tính FDR ở mức precursor, peptide và protein. Cần biết project đã lọc ở mức nào.
- **Định dạng đầu ra khác nhau.** Bài báo nhận xét rằng mỗi phần mềm hoạt động tốt nhất trong hệ sinh thái riêng của nó, với định dạng đầu ra khác nhau, nên khó tích hợp. Hiện Skyline là nền tảng chính tích hợp được kết quả từ nhiều phần mềm. Các định dạng chuẩn như mzTab, được ProteomeXchange hỗ trợ, đang được thúc đẩy để tăng tính minh bạch.
- **Benchmark là cách kiểm tra quy trình của bạn.** Trước khi áp dụng một quy trình cho dữ liệu PRIDE, có thể chạy thử trên một bộ HYE công khai để xem nó có trả lại đúng ba cụm 0, 1, −2 không.

*Nguồn: Lou & Shui (2024), mục "Conclusion and outlook"; Module 4, slide 51, 53. Các khuyến nghị cho dữ liệu PRIDE là suy luận của mình.*

# **Nguồn và đọc thêm**

- Lou, R. & Shui, W. (2024). [Acquisition and Analysis of DIA-Based Proteomic Data: A Comprehensive Survey in 2023](https://doi.org/10.1016/j.mcpro.2024.100712). *Molecular & Cellular Proteomics* 23(2), 100712. Các mục từ "Strategies for DIA data analysis" đến "Conclusion and outlook", Bảng 1–6 và Hình 4. Phụ lục trực tuyến: [Shui-Group.github.io/DIAReviewAppendix](https://Shui-Group.github.io/DIAReviewAppendix).
- Roux-Dalvai, F. (2024). Module 4: DIA, khoá Proteomics của bioinformatics.ca, slide 16, 18, 32–53.
- Các bài trước trong series: bài 4 (DDA: database search, target-decoy, suy luận protein), bài 5 (các sơ đồ thu dữ liệu DIA, giải chồng bằng NNLS).