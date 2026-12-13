---
layout: post
title: "Tiền xử lý dữ liệu proteomics: từ đặc trưng LC-MS đến bảng protein group"
status: ongoing
categories: biology
author: exma23
---
# **Tổng quan**

Sinitcyn, Rudolph và Cox (2018) chia proteomics tính toán thành hai mảng lớn:

1. **Nhận diện và định lượng** peptide, protein và PTM từ dữ liệu phổ. Mảng này biến file raw thành một bảng số.
2. **Phân tích hạ nguồn (downstream analysis):** diễn giải sinh học các kết quả định lượng đó.

Bài này đi qua mảng thứ nhất, cộng các bước chuẩn bị đầu tiên của mảng thứ hai (chuẩn hoá, lọc, điền giá trị thiếu). Kết quả cuối là một ma trận: mỗi hàng là một protein group (hoặc một vị trí PTM), mỗi cột là một mẫu. Bài 10 nói về những phân tích làm được trên ma trận đó.

Bài báo tập trung vào proteomics bottom-up kiểu DDA, định dạng phổ biến nhất. Ở nhiều chỗ, tác giả dùng MaxQuant và Perseus làm ví dụ cụ thể. Theo các tác giả, khi chọn phần mềm nên xem bốn yếu tố: độ ổn định, dễ dùng, khả năng chạy song song, và mức độ tự động hoá.

Một số nội dung đã có ở bài 4 (database search, target-decoy, suy luận protein). Bài này bổ sung góc nhìn của Cox: các bước xử lý tín hiệu MS1 trước khi nhận diện, các cách tìm PTM chưa biết, và các thuật toán định lượng như MaxLFQ.

*Nguồn: Sinitcyn, Rudolph & Cox (2018), phần Introduction và Hình 2.*

# **1. Bối cảnh: dữ liệu và tài nguyên cộng đồng**

**Quy trình bottom-up** (Hình 2 của bài báo):

1. Protein được tách chiết từ mẫu. Có thể làm giàu bào quan hoặc tinh sạch ái lực. Protein được cắt thành peptide; peptide có thể được làm giàu theo PTM.
2. Sau khi tách bằng HPLC, peptide được ion hoá.
3. Peptide đi vào máy khối phổ độ phân giải cao. Phổ MS1 chứa các mẫu đồng vị (isotope pattern) của peptide, được ghi theo chu kỳ khoảng một giây.
4. Precursor được chọn để bẻ vỡ, và phổ MS2 được ghi.
5. Cả MS1 và MS2 được ghi ra đĩa, thường vài gigabyte cho mỗi lần chạy LC-MS.

**Ba định dạng thu dữ liệu** (Hình 1): DDA (máy chọn n đặc trưng mạnh nhất, tạm loại các khối lượng vừa chọn), DIA (bẻ vỡ các dải khối lượng cố định, xem bài 5 và 6), và targeted (theo dõi danh sách peptide định trước, xem bài 7).

**Tài nguyên cộng đồng:**

- Các kho dữ liệu công khai, như những kho thuộc ProteomeXchange. Bài báo khuyến nghị nộp dữ liệu raw cho mọi công bố proteomics.
- UniProt: nguồn trình tự protein và thông tin chức năng, toàn diện, chất lượng cao và miễn phí.
- Ensembl: kho trình tự lấy genome làm trung tâm, quan trọng vì hầu hết trình tự amino acid có thể đặt vào bối cảnh trình tự nucleic acid mã hoá nó.
- Các công cụ chuyên dụng để phân tích lại dữ liệu cộng đồng.

*Nguồn: Sinitcyn et al. (2018), Introduction, Hình 1 và 2.*

# **2. Đặc trưng LC-MS: xử lý tín hiệu MS1**

## 2.1. Đặc trưng là gì

Một peak trong phổ ứng với một loại phân tử có thành phần nguyên tố cố định và số nucleon xác định, tức một dạng đồng vị cụ thể. Máy hiện nay đủ độ phân giải để tách được mẫu đồng vị của peptide (bài 1). Với độ phân giải cực cao, còn thấy được **cấu trúc tinh vi đồng vị (isotopic fine structure)** của peptide khối lượng thấp, cho thêm thông tin về thành phần nguyên tử.

Hình 3a của bài báo vẽ cùng một đặc trưng MS1 ở ba độ phân giải. Ở 1.000 (FWHM), mẫu đồng vị không tách được. Ở 1.000.000, thấy cả cấu trúc tinh vi. Với protein nguyên vẹn (top-down), việc tách đồng vị vẫn khó: với mỗi trạng thái điện tích của một kháng thể, thường chỉ thấy một "đường bao", không tách được từng peak đồng vị.

**Đặc trưng là vật thể nhiều chiều.** Vì máy nối với LC, mỗi peak trở thành một vật thể 3 chiều trong không gian m/z – retention time – cường độ (Hình 3b). Thêm ion mobility thì thành 4 chiều.

**Với người học CS:** bài báo chỉ ra rằng về mặt số chiều, phát hiện đặc trưng MS tương đương với phát hiện đặc trưng trong ảnh 2D, hoặc ghép voxel thành khối 3D. Nhưng dữ liệu MS có thêm những quy luật riêng, nên bài toán thường đơn giản hơn nhận dạng vật thể tổng quát. Nên tận dụng các giả định riêng của từng loại máy để dùng thuật toán nhanh hơn.

## 2.2. Khử đồng vị (deisotoping)

Sau khi phát hiện các đặc trưng ứng với từng peak đồng vị, phần mềm ghép chúng thành mẫu đồng vị. Bước này gọi là khử đồng vị.

Một mô hình phổ biến là **Averagine**. Mô hình này dựa trên quan sát rằng gần như mọi peptide có cùng khối lượng xấp xỉ thì có thành phần nguyên tố tương tự. Averagine giả định peptide được tạo từ một số lượng "trung bình" của 20 amino acid, theo tần suất xuất hiện tự nhiên của chúng. Từ đó mô hình dự đoán khoảng cách giữa các peak đồng vị và chiều cao tương đối của chúng.

- Averagine thường đủ dùng khi chưa tách được cấu trúc tinh vi.
- Khi tách được cấu trúc tinh vi, phải dùng thành phần nguyên tử thật của các peptide ứng viên.
- Với đặc trưng nhiều chiều, việc các peak đồng vị ra khỏi cột cùng lúc chính xác cũng được tận dụng để tăng độ đặc hiệu.

Thường thì thông tin phổ không đủ để xác định thành phần nguyên tố. Nhưng từ đặc trưng nhiều chiều, ta có được trạng thái điện tích, và một ước lượng rất chính xác của khối lượng đơn đồng vị.

## 2.3. Ghép n-plex cho nhãn MS1

Với các kỹ thuật gắn nhãn đồng vị ở MS1, như SILAC hay dimethyl, phần mềm tìm các nhóm mẫu đồng vị (n-plex) ngay trong dữ liệu MS1, trước cả khi nhận diện peptide. Cách làm tương tự khử đồng vị: các mẫu đồng vị trong một n-plex phải cách nhau những khoảng khối lượng xác định trước.

Ngoại lệ là gắn nhãn ¹⁵N, trong đó mọi nguyên tử nitơ được thay hoàn toàn bằng đồng vị nặng. Khi đó khoảng cách phụ thuộc số nitơ của từng peptide, nên không cố định. Các mẫu đồng vị trong một n-plex thường ra khỏi cột cùng lúc (tuỳ loại nhãn), và điều này được tận dụng khi ghép.

## 2.4. Hiệu chỉnh khối lượng

**Độ chụm khác độ chính xác.** Máy hiện đại cho phép đo khối lượng rất chụm (precision cao). Nhưng điều đó không tự động có nghĩa là chính xác (accuracy cao), vì có sai số hệ thống.

Hình 3c cho thấy sai số khối lượng của peptide trước khi hiệu chỉnh, vẽ theo m/z và theo retention time. Sai số hệ thống thường phi tuyến và phụ thuộc nhiều biến: m/z, retention time, cường độ tín hiệu, và chỉ số ion mobility nếu có.

**Cách hiệu chỉnh.** Hiệu chỉnh phi tuyến nhiều chiều rất khó nếu chỉ có vài điểm hiệu chỉnh, như khi dùng các phân tử chuẩn thêm vào mẫu. Vì vậy, với mẫu phức tạp, tốt hơn là dùng chính các peptide trong mẫu làm điểm hiệu chỉnh. MaxQuant làm điều này bằng chiến lược nhận diện hai tầng:

1. Nhận diện sơ bộ một tập peptide chắc chắn.
2. Dùng chúng để dựng đường hiệu chỉnh phi tuyến, rồi nhận diện lại.

Hình 3d cho thấy độ chính xác khối lượng tăng lên nhiều lần sau khi hiệu chỉnh.

**Với người học CS:** đây là bài toán hồi quy phi tuyến. Biến mục tiêu là sai số khối lượng; biến đầu vào là m/z, RT, cường độ và ion mobility; dữ liệu huấn luyện là các peptide đã nhận diện chắc chắn.

## 2.5. Căn chỉnh retention time

Sắc ký thường không lặp lại hoàn toàn, nên RT giữa các lần chạy LC-MS thường không so sánh được trực tiếp. Lệch phi tuyến vài phút là chuyện thường gặp. Vì vậy người ta phát triển các thuật toán căn chỉnh RT giữa nhiều lần chạy (Hình 3e), thường phải là căn chỉnh phi tuyến.

MaxQuant dùng một **cây dẫn đường (guide tree)** dựng từ độ giống nhau giữa các mẫu. Nhờ vậy không cần chọn một lần chạy làm "bản gốc" để mọi lần chạy khác căn theo. Ion mobility cũng có thể được căn chỉnh giữa các lần chạy bằng cách tương tự.

## 2.6. Match between runs

Sau khi hiệu chỉnh khối lượng, RT và ion mobility, có thể **chuyển danh tính** giữa các lần chạy liên quan (Hình 3f). Một đặc trưng MS1 đã được nhận diện bằng MS2 ở lần chạy A. Ở lần chạy B, có một đặc trưng chưa được nhận diện nhưng có cùng khối lượng, điện tích, RT và ion mobility. Danh tính được gán cho đặc trưng ở lần chạy B.

- **Lợi ích:** hồ sơ định lượng qua nhiều mẫu đầy đủ hơn, giảm một phần tính ngẫu nhiên của DDA (bài 3 và 4).
- **Rủi ro:** xác định và kiểm soát FDR cho kiểu ghép này còn khó và đang được nghiên cứu. Theo bài báo, nếu các mẫu giống nhau, tỉ lệ lỗi do ghép ở mức chấp nhận được.

*Nguồn: Sinitcyn et al. (2018), mục "Liquid chromatography–mass spectrometry features" và Hình 3. Các liên hệ "với người học CS" là của mình; liên hệ với nhận dạng ảnh có trong bài báo, liên hệ với hồi quy phi tuyến là của mình.*

# **3. Nhận diện peptide**

## 3.1. Database search và target-decoy

Cách phổ biến nhất là database search (bài 4):

1. Cơ sở dữ liệu được tạo từ mọi trình tự protein đã biết hoặc được cho là được mã hoá trong genome của sinh vật.
2. Trình tự protein được cắt in silico theo quy tắc cắt của enzyme dùng trong thí nghiệm, ví dụ trypsin cắt sau K hoặc R.
3. Với mỗi peptide in silico, phần mềm tính danh sách khối lượng mảnh mong đợi, theo các vị trí đứt khung peptide của kỹ thuật bẻ vỡ đã dùng.
4. Với mỗi phổ MS2 đo được, phần mềm tính điểm khớp với mọi phổ lý thuyết nằm trong dung sai khối lượng peptide. PSM có điểm cao nhất là ứng viên cho danh tính peptide.

PSM điểm cao nhất vẫn có thể sai, nên hầu hết quy trình kiểm soát FDR bằng target-decoy (Hình 4b). Phổ được tìm trên cả cơ sở dữ liệu target lẫn decoy. So sánh phân bố điểm của PSM target và decoy, ta tính được xác suất lỗi hậu nghiệm (posterior error probability, PEP) và kiểm soát FDR. Một cách tạo decoy là đảo ngược trình tự target, tạo ra các peptide không có trong tự nhiên.

**Dùng thêm đặc điểm ngoài điểm số.** Các đặc điểm như độ dài peptide và số vị trí cắt bị sót giúp phân biệt đúng và sai tốt hơn, nên nhận diện được nhiều peptide đáng tin hơn.

- Trong MaxQuant, PEP của một PSM là xác suất PSM đó sai, có điều kiện theo điểm số và các thuộc tính khác của peptide.
- PeptideProphet và Percolator dùng phân tích phân biệt tuyến tính (LDA) hoặc máy vector hỗ trợ (SVM) với cùng mục đích.

**Học máy cho nhận diện.** Bài báo (2018) ghi nhận hai kết quả trái ngược. Dùng học máy dự đoán mẫu cường độ trong phổ MS2 để hỗ trợ chấm điểm đã không cải thiện được so với phương pháp tốt nhất lúc đó. Ngược lại, học sâu cho nhận diện de novo thì cho cải thiện. Các bài sau này (bài 6 và 7) cho thấy dự đoán phổ bằng học sâu nay đã được dùng rộng rãi.

## 3.2. De novo và sequence tag

De novo chỉ dùng thông tin trong phổ và đặc điểm của kỹ thuật bẻ vỡ. Hiệu khối lượng giữa một số cặp peak bằng khối lượng amino acid, và được hiểu là các ion liên tiếp trong một dãy mảnh, ví dụ ion y hoặc b với CID. Nếu dãy hiệu này nối được từ đầu N đến đầu C, peptide được nhận diện mà không cần cơ sở dữ liệu.

Một dãy amino acid de novo chưa đầy đủ gọi là **sequence tag**. Hai đầu của nó có thể được hoàn thiện bằng tổng khối lượng amino acid và PTM. Một cách tiếp cận đáng chú ý là lai giữa database search và de novo: chỉ cần một ít thông tin de novo, nên giữ được độ nhạy cao của database search.

## 3.3. Định vị PTM

Khi một peptide được nhận diện là mang một hoặc nhiều PTM, vị trí của PTM trên trình tự có thể chưa chắc chắn hoàn toàn. Cần một điểm số cho biết, với mỗi amino acid có thể bị biến đổi, mức độ chắc chắn rằng PTM nằm ở đó (Hình 4c).

**Ví dụ.** Một peptide có ba vị trí có thể bị phospho hoá (S, T, Y), nhưng từ khối lượng peptide ta biết nó chỉ bị phospho hoá một lần. Cần xác định vị trí nào mang phosphate, và dùng bằng chứng từ phổ để tính xác suất cho từng vị trí.

- Đặc điểm quan trọng nhất là các **ion quyết định vị trí (site-determining ions)**: các mảnh khớp với giả thuyết vị trí này nhưng không khớp với giả thuyết kia.
- Trong MaxQuant, xác suất định vị được tính bằng trung bình có trọng số của điểm Andromeda dạng mũ, trên mọi cấu hình phospho hoá có thể có.

**Ví dụ tính tay của mình** (không có trong bài báo): peptide ...S...T... có hai vị trí ứng viên. Ion b₃ chứa S nhưng không chứa T. Nếu phosphate nằm ở S, b₃ nặng thêm khoảng 80 Da; nếu nằm ở T, b₃ không đổi. Peak b₃ quan sát được ở khối lượng nào cho biết vị trí nào đúng. b₃ là một ion quyết định vị trí.

## 3.4. Tìm PTM chưa biết trước: open search và dependent peptide

**Cách thông thường** là khai báo PTM là biến đổi biến thiên (variable modification) khi tìm kiếm. Cách này rất nhạy, nhưng phải khai báo mọi PTM từ trước. Số PTM khai báo được cũng bị giới hạn, vì số dạng peptide biến đổi bùng nổ tổ hợp, làm cơ sở dữ liệu phình to (xem bài 7, mục 7.4).

**Open search** không mở rộng cơ sở dữ liệu. Thay vào đó, nó nới rộng cửa sổ dung sai khối lượng của precursor ở MS1, ví dụ ±500 Da, nhưng giữ dung sai khối lượng mảnh thấp. Nhờ vậy, một peptide biến đổi vẫn khớp được với trình tự gốc không biến đổi, dù khoảng 50% số mảnh bị dịch đi do biến đổi. Số ứng viên rất lớn nên open search tốn nhiều tính toán; các cách gần đây dùng đánh chỉ mục ion mảnh (fragment ion indexing) để tăng tốc đáng kể. Sau open search, vẫn phải định vị biến đổi.

**Dependent peptide search** (có trong MaxQuant) là cách tổng quát để nhận diện lại các phổ MS2 chưa được gán. Nó giả định rằng mẫu chứa không chỉ peptide biến đổi (peptide "phụ thuộc") mà còn cả peptide gốc không biến đổi (peptide "cơ sở").

1. Chạy một lượt tìm kiếm bất kỳ, thu được các phổ đã nhận diện và các phổ chưa gán.
2. So mọi phổ chưa gán với mọi phổ đã nhận diện, đồng thời định vị biến đổi.
3. Hiệu khối lượng giữa hai peptide là khối lượng giả định của biến đổi. Nó được dùng để tạo dãy ion bị dịch cho từng vị trí trên peptide.
4. Cặp khớp có điểm cao nhất cho biết trình tự peptide, khối lượng biến đổi và vị trí biến đổi.

Hình 4e liệt kê các biến đổi thường gặp nhất trong một lượt dependent peptide search điển hình. Một vài ví dụ: deamidation khoảng 17%, acetaldehyde khoảng 8%, oxy hoá khoảng 8%, các biến đổi liên quan đến cysteine khoảng 8%, acetyl hoá khoảng 5%, dioxy hoá khoảng 5%, peptide mới khoảng 4%, mất ammonia khoảng 3%. Nhiều biến đổi trong số này sinh ra khi xử lý mẫu, khớp với nhận xét của Martens ở bài 7.

## 3.5. Các chủ đề đặc biệt

- **Peptide nối chéo (cross-linked):** hai peptide được nối với nhau, nên không gian tìm kiếm tăng rất mạnh vì phải xét từng cặp peptide.
- **Proteogenomics:** nhận diện peptide dựa trên cơ sở dữ liệu protein tuỳ chỉnh, tạo từ dữ liệu genome hoặc transcriptome. Không gian tìm kiếm thường lớn hơn, vì có thể dùng dịch mã ba hoặc sáu khung đọc từ trình tự genome. Không gian này cũng không đồng nhất: từ các trình tự protein đã kiểm chứng thủ công, đến các vùng genome dịch mã in silico không có bằng chứng biểu hiện. Vì vậy cần các biện pháp riêng khi nhận diện.
- **Loài chưa có genome:** cần công cụ kết hợp dữ liệu giải trình tự chưa đầy đủ với trình tự tương đồng từ các loài gần.

*Nguồn: Sinitcyn et al. (2018), mục "Peptide identification" và Hình 4. Ví dụ ion b₃ là của mình. Nhận xét rằng dự đoán phổ bằng học sâu nay đã phổ biến lấy từ Shuken (2023, mục 7.2) và Lou & Shui (2024).*

# **4. Suy luận protein và FDR**

## 4.1. Quan hệ nhiều–nhiều

Suy luận protein là ghép peptide thành danh sách protein. Bước này then chốt, vì peptide thường chỉ là công cụ kỹ thuật để nghiên cứu protein. Quan hệ giữa peptide và protein là **nhiều–nhiều**: một protein cho ra nhiều peptide, nhưng một peptide cũng có thể đến từ nhiều protein. Dựa trên các peptide đã nhận diện, những protein có chung trình tự có thể không phân biệt được với nhau. Vì vậy cần gộp nhóm các trình tự protein dư thừa.

## 4.2. Peptide dài hơn thì nhiều thông tin hơn

Peptide duy nhất cho một protein có giá trị hơn peptide dùng chung. Trung bình, peptide dài hơn dễ là duy nhất hơn.

Bài báo đưa một ước lượng theo bậc độ lớn. Giả sử peptide được tạo ngẫu nhiên từ 20 amino acid, và proteome người có kích thước như bản UniProt 2017_09: 93.588 trình tự protein, tổng cộng 37.118.756 amino acid. Số lần trung bình một peptide ngẫu nhiên dài L xuất hiện trong proteome xấp xỉ:

\[ \text{số lần xuất hiện} \approx \frac{37.118.756}{20^L} \]

| Độ dài L | 20^L | Số lần xuất hiện trung bình | Ý nghĩa |
| --- | --- | --- | --- |
| 5 | 3.200.000 | khoảng 12 | Gần như vô giá trị |
| 6 | 64.000.000 | khoảng 0,6 | Vừa đủ có ích, nhưng nhiều peptide vẫn không duy nhất |
| 7 | 1.280.000.000 | khoảng 0,03 | Trung bình là có thông tin và hữu ích |

Theo mô hình này, chỉ peptide dài từ 7 amino acid trở lên mới trung bình có thông tin. Các tác giả nói kết luận này vẫn đúng với dữ liệu thật, dù thực tế cần xét thêm peptide tryptic và quan hệ paralog giữa các gene.

## 4.3. Hai nhóm thuật toán

- **Mô hình tiết kiệm (parsimonious):** áp dụng nguyên tắc dao cạo Occam, tìm tập protein nhỏ nhất giải thích được các peptide quan sát. Thường dùng heuristic tham lam nhanh (đây là bài toán set cover ở bài 4).
- **Mô hình thống kê:** có thể gộp rất nhiều nhận diện peptide yếu để suy ra sự tồn tại của một protein.

Với cả hai loại, nên đặt ngưỡng chất lượng nhận diện peptide, ví dụ FDR 1% cho PSM. Nhận diện peptide chất lượng cao cho kết luận chắc chắn về protein, còn peptide nhận diện yếu có thể làm giảm độ chính xác định lượng protein.

## 4.4. Protein group: đơn vị cơ bản của bảng kết quả

Lý tưởng nhất, đầu ra của bước suy luận là một **danh sách protein group**. Mỗi nhóm chứa các protein không phân biệt được với nhau dựa trên peptide quan sát được. Có hai trường hợp:

1. Các protein trong nhóm có cùng đúng một tập peptide đã nhận diện.
2. Tập peptide của protein này là tập con thực sự của protein kia. Khi đó, giả sử protein kia có trong mẫu, không có bằng chứng nào cho sự tồn tại của protein này.

Vì vậy, đơn vị chuẩn của bảng định lượng proteomics là **protein group**, không phải protein riêng lẻ. Bài 10 nói rõ hơn về khi nào có thể nói đến protein riêng lẻ.

## 4.5. Lỗi phình to từ peptide lên protein

Đây là hiện tượng đã biết rõ: dù FDR được kiểm soát chặt ở mức PSM, nếu không có biện pháp bổ sung, FDR ở mức protein có thể lớn tuỳ ý. Vì vậy cần dùng quy trình kiểm soát FDR ở mức protein, nhất là khi số protein nhận diện được là một kết quả quan trọng của nghiên cứu.

*Nguồn: Sinitcyn et al. (2018), mục "Protein inference and false discovery rate". Bảng 20^L do mình tính lại bằng code từ số liệu của bài báo, khớp với các giá trị 12, 0,6 trong bài.*

# **5. Định lượng**

## 5.1. Tuyệt đối và tương đối

Nhiều phản ứng ở mức protein không phải là bật hay tắt hoàn toàn một protein, mà là những thay đổi nồng độ nhỏ nhưng quan trọng. Vì vậy proteomics định lượng mạnh hơn nhiều so với chỉ liệt kê protein.

- **Định lượng tuyệt đối:** xác định số bản sao hoặc nồng độ của protein trong một mẫu.
- **Định lượng tương đối:** xác định tỉ lệ hoặc mức thay đổi tương đối của nồng độ protein giữa các mẫu.

Cả hai đều làm được có hoặc không có nhãn.

## 5.2. Ba nhóm tính toán

Từ góc độ tính toán, phân biệt nhãn chuyển hoá hay nhãn hoá học không quan trọng. Điều quan trọng là tín hiệu định lượng xuất hiện ở đâu (Hình 5):

| Nhóm | Ví dụ | Tín hiệu định lượng |
| --- | --- | --- |
| Label-free | — | So sánh XIC của cùng một đặc trưng peptide giữa các lần chạy khác nhau |
| Nhãn MS1 | SILAC, dimethyl, NeuCode | Các mẫu là các mẫu đồng vị gắn nhãn khác nhau trong cùng phổ MS1 |
| Nhãn MS2 (isobaric) | iTRAQ, TMT | Reporter ion ở vùng khối lượng thấp của phổ MS2 |

## 5.3. Label-free và MaxLFQ

Label-free gặp hai thách thức riêng: chuẩn hoá cường độ giữa các lần chạy, và tương thích với việc phân đoạn mẫu trước khi chạy.

**MaxLFQ** (trong MaxQuant):

- **Đầu vào:** cường độ của các đặc trưng peptide MS1, có thể gồm cả các đặc trưng có được nhờ match between runs.
- **Đầu ra:** hồ sơ lượng tương đối của protein qua nhiều mẫu.
- **Chuẩn hoá:** áp dụng một quy trình chuẩn hoá cường độ cho từng lần chạy, tính đến việc mẫu có thể đã được phân đoạn.
- **Thuật toán:** dựng hồ sơ cường độ protein khớp tốt nhất với tỉ lệ protein tính được trong mọi phép so sánh từng cặp mẫu. Trong mỗi cặp, chỉ dùng peptide có mặt ở cả hai mẫu, nên phép so sánh tương đối rất chính xác.
- **Mở rộng quy mô:** dùng một mạng độ giống nhau giữa các mẫu cho bước chuẩn hoá, nên chạy tốt với dữ liệu lớn, định lượng được hàng trăm mẫu với nhau.

Vì vậy MaxLFQ chính xác hơn việc chỉ cộng mọi cường độ peptide của một protein.

**Ví dụ tính tay đơn giản hoá** (không phải thuật toán đầy đủ). Một protein ở ba mẫu S1, S2, S3. Từ peptide dùng chung trong từng cặp, ta có các tỉ lệ log₂ (trung vị của tỉ lệ peptide):

- log₂(S2/S1) = 1,0
- log₂(S3/S1) = 2,1
- log₂(S3/S2) = 0,9

Ba tỉ lệ này không hoàn toàn nhất quán, vì 1,0 + 0,9 = 1,9, khác 2,1. Tìm hồ sơ log₂ x₁, x₂, x₃ sao cho các hiệu x₂ − x₁, x₃ − x₁, x₃ − x₂ gần ba tỉ lệ trên nhất theo bình phương tối thiểu. Lấy S1 làm gốc, kết quả là S1 = 0, S2 ≈ 1,07, S3 ≈ 2,03. Đây là ý tưởng "khớp tốt nhất với mọi tỉ lệ từng cặp".

## 5.4. Nhãn MS1

Nhãn MS1 hứa hẹn chính xác hơn label-free, vì tận dụng được việc các đặc trưng ra khỏi cột cùng lúc trong cùng một lần chạy. Tỉ lệ có thể tính riêng ở từng phổ MS1 dọc theo đỉnh sắc ký, và riêng cho từng peak đồng vị. Kết quả là rất nhiều ước lượng tỉ lệ, được tóm lại bằng trung vị. Ước lượng này ít bị ảnh hưởng bởi peptide khác ra khỏi cột cùng lúc. So với label-free, nơi cường độ được tính riêng cho từng đặc trưng rồi mới chia, tỉ lệ ở nhãn MS1 chính xác hơn.

**Vấn đề:** khi ghép n-plex, mẫu đồng vị của một số kênh có thể bị thiếu, đặc biệt với peptide từ protein ít. MaxQuant có thuật toán **requantification** tìm dấu vết của các mẫu đồng vị này ở gần mức nhiễu.

**Super-SILAC:** dùng một kênh nhãn làm chuẩn chung. Cách này cho phép định lượng các mẫu không gắn nhãn với độ chính xác của nhãn, bằng cách dùng "tỉ lệ của tỉ lệ" để so sánh các mẫu với nhau. Về tính toán, mẫu lai này được xử lý như mẫu nhãn MS1 ở bước phát hiện đặc trưng, nhưng phân tích hạ nguồn gần như mẫu label-free.

## 5.5. Nhãn isobaric và nén tỉ lệ

Ưu điểm lớn nhất của nhãn isobaric là khả năng ghép nhiều mẫu. Bài báo (2018) ghi tối đa 11 mẫu với thuốc thử TMT lúc đó; Shuken (2023) ghi tới 18 mẫu, và Module 2 (2024) cũng ghi 18 (bài 2).

**Nhược điểm** là peptide khác ra khỏi cột cùng lúc và nằm trong cửa sổ cô lập gây nén tỉ lệ. Nói chính xác, bẻ vỡ chung làm tỉ lệ sai theo những cách tuỳ ý và khác nhau cho từng peptide. Nhưng vì thường đúng là hầu hết protein không thay đổi giữa các mẫu, các peptide bị bẻ vỡ chung nhiều khả năng có tỉ lệ 1:1. Do đó tỉ lệ của các protein thay đổi bị nén về phía 1.

**Cách giảm nén bằng thực nghiệm:** tinh sạch pha khí, MultiNotch MS3, dùng ion bổ sung (complementary ions).

**Cách giảm nén bằng tính toán:**

- Reporter ion cường độ thấp mang nhiều nhiễu hơn và bị ảnh hưởng bởi tín hiệu bẻ vỡ chung nhiều hơn. Vì vậy peptide có reporter ion mạnh hơn nên được đặt trọng số cao hơn khi tính cường độ protein.
- Tính tỉ lệ tín hiệu precursor trên tổng tín hiệu MS1 trong cửa sổ cô lập (thường gọi là precursor intensity fraction). Đại lượng này dùng để lọc peptide cho định lượng, và ở một mức độ nào đó, để hiệu chỉnh nén tỉ lệ.

## 5.6. Ước lượng lượng tuyệt đối: iBAQ, Top3, proteomic ruler

Có thể ước lượng xấp xỉ lượng tuyệt đối của protein bằng các công thức đơn giản như **iBAQ** hoặc **Top3**.

**Vấn đề cần giải quyết:** các peptide của một protein có "flyability" rất khác nhau. Flyability là thuật ngữ gộp hiệu suất ion hoá, truyền ion và phát hiện. Vì vậy peptide không so sánh trực tiếp được với nhau để định lượng. Có hai cách giải:

- Lấy trung bình trên nhiều peptide (ý tưởng của iBAQ).
- Chọn các peptide mạnh nhất, vốn thường có flyability cao (ý tưởng của Top3).

**Ví dụ tính tay với iBAQ.** Theo định nghĩa thường dùng (Schwanhäusser et al., 2011; bài báo này không ghi công thức), iBAQ bằng tổng cường độ peptide chia cho số peptide có thể quan sát được về mặt lý thuyết của protein.

- Protein A có ba peptide quan sát được, cường độ 4×10⁶, 2×10⁶, 3×10⁶, và 12 peptide có thể quan sát về lý thuyết. iBAQ = 9×10⁶ / 12 = 7,5×10⁵.
- Protein B có hai peptide, cường độ 5×10⁶ và 4×10⁶, và 4 peptide có thể quan sát. iBAQ = 9×10⁶ / 4 = 2,25×10⁶.

Hai protein có cùng tổng cường độ, nhưng protein A dài hơn, sinh ra nhiều peptide hơn. Sau khi chia, B được ước lượng nhiều gấp ba lần A.

**Proteomic ruler:** với tế bào nhân thực, có thể thêm một thang tuyệt đối bằng tín hiệu của histone. Phương pháp giả định tín hiệu histone tỉ lệ với lượng DNA trong mẫu.

## 5.7. Định lượng peptide và PTM

Định lượng PTM khác định lượng protein: chỉ dùng được một hoặc vài đặc trưng, trong khi ở mức protein, độ chính xác có được nhờ gộp thông tin định lượng từ nhiều peptide. Vì vậy dữ liệu PTM thường biến thiên nhiều hơn và có nhiều giá trị thiếu hơn dữ liệu protein.

Khi có cả dữ liệu làm giàu PTM lẫn dữ liệu proteome, có thể tính **độ chiếm chỗ (occupancy)**: tỉ lệ phần trăm số phân tử protein bị biến đổi tại một vị trí PTM.

*Nguồn: Sinitcyn et al. (2018), mục "Quantification" và Hình 5. Ví dụ MaxLFQ đơn giản hoá và ví dụ iBAQ là của mình, đã tính bằng code; công thức iBAQ là kiến thức chung của mình, không có trong bài báo. Tên "precursor intensity fraction" là cách gọi thông dụng mình thêm vào. Số plex TMT năm 2023–2024 lấy từ Shuken (2023) và Module 2.*

# **6. Các bước chuẩn bị trước khi phân tích**

Khi đã nhận diện và định lượng protein trên nhiều mẫu, ta có một ma trận: **hàng là protein (hoặc protein group), cột là mẫu, ô là lượng protein hoặc tỉ lệ lượng**. Với dữ liệu PTM, hàng là peptide biến đổi hoặc vị trí biến đổi.

Theo bài báo, trước hầu hết các phân tích có một số bước chuẩn bị (Hình 6a, bước 1–2):

1. **Nạp dữ liệu** dưới dạng ma trận.
2. **Chuẩn hoá** cường độ hoặc tỉ lệ.
3. **Lọc dữ liệu.**
4. **Điền giá trị thiếu (imputation)**, nếu cần.
5. **Kiểm tra trực quan** phân bố giá trị định lượng bằng histogram.

Bài báo chỉ liệt kê các bước này mà không đi vào chi tiết. Dưới đây là phần giải thích của mình, nối với các bài trước:

- **Lấy logarit:** cường độ protein có phân bố lệch phải rất mạnh. Lấy log₂ làm phân bố gần chuẩn hơn, và biến tỉ lệ thành hiệu: log₂(A/B) = log₂A − log₂B (Shuken 2023, mục 5.4; bài 4).
- **Lọc:** loại chất nhiễm, decoy, và các protein chỉ được nhận diện ở quá ít mẫu (bài 4).
- **Chuẩn hoá:** sửa biến thiên kỹ thuật giữa các lần chạy, ví dụ chênh lệch lượng mẫu đưa vào hay độ nhạy của máy trôi (bài 2, mục 3). Có các cách từ đơn giản (căn trung vị) đến phức tạp (LOESS, vsn), tuỳ loại sai lệch.
- **Điền giá trị thiếu:** cần biết giá trị thiếu đến từ đâu. Thiếu vì peptide không được chọn để bẻ vỡ (tính ngẫu nhiên của DDA) khác với thiếu vì protein quá ít, dưới ngưỡng phát hiện. Perseus có một cách phổ biến cho trường hợp thứ hai: điền bằng giá trị lấy ngẫu nhiên từ một phân bố chuẩn dịch về phía cường độ thấp. Cách nào cũng là một giả định, nên cần ghi rõ.

*Nguồn: Sinitcyn et al. (2018), đầu mục "Exploratory statistics" và Hình 6a. Phần giải thích chi tiết từng bước là của mình, dựa trên Shuken (2023, mục 5.4) và các bài trước; cách điền giá trị của Perseus là kiến thức chung của mình, không có trong bài báo.*

# **7. Điều này ảnh hưởng gì đến dữ liệu**

- **Match between runs làm bảng đầy đủ hơn nhưng có rủi ro.** FDR của bước ghép chưa được kiểm soát chặt, và chỉ an toàn khi các mẫu giống nhau. Khi gộp dữ liệu từ nhiều project PRIDE, không nên ghép danh tính giữa các project rất khác nhau.
- **Hiệu chỉnh khối lượng và căn chỉnh RT dựa trên dữ liệu của chính lần chạy.** Xử lý lại toàn bộ dữ liệu bằng cùng một phần mềm giúp các bước này nhất quán.
- **Đơn vị hàng là protein group.** Các phần mềm khác nhau gộp nhóm khác nhau, nên ID nhóm từ các project khác nhau không ghép thẳng được.
- **Lượng label-free, iBAQ và nhãn có ý nghĩa khác nhau.** MaxLFQ cho hồ sơ tương đối qua các mẫu; iBAQ cho ước lượng xấp xỉ lượng tuyệt đối trong một mẫu; TMT cho tỉ lệ giữa các kênh trong cùng một lần chạy, có thể bị nén. Không trộn các loại giá trị này trong cùng một cột.
- **Dữ liệu PTM nhiễu hơn dữ liệu protein,** nên cần nhiều replicate hơn để có cùng sức mạnh thống kê (bài 10).

*Nguồn: các hệ quả là suy luận của mình từ Sinitcyn et al. (2018).*

# **Nguồn và đọc thêm**

- Sinitcyn, P., Rudolph, J. D. & Cox, J. (2018). [Computational Methods for Understanding Mass Spectrometry–Based Shotgun Proteomics Data](https://doi.org/10.1146/annurev-biodatasci-080917-013516). *Annual Review of Biomedical Data Science* 1, 207–234. Phần Introduction và "Identification and quantification of peptides, proteins, and posttranslational modifications", Hình 1–5.
- Shuken, S. R. (2023). [An Introduction to Mass Spectrometry-Based Proteomics](https://doi.org/10.1021/acs.jproteome.2c00838). *Journal of Proteome Research* 22, 2151–2171. Mục 5.4 và 7.2.
- Các bài trước trong series: bài 2 (thiết kế thí nghiệm, định lượng SILAC/TMT), bài 4 (DDA), bài 7 (PTM và open search). Bài tiếp theo: bài 10 (phân tích hạ nguồn).