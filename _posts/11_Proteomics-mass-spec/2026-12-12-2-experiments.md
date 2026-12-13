---
layout: post
title: Mass spectrometry proteomics data
status: ongoing
categories: biology
author: exma23
---
# **1. Chuẩn bị mẫu (sample preparation)**

Quy trình chung gồm tám bước, mỗi bước được giải thích bên dưới:
1. Phá mẫu: với mô hoặc mẫu thực vật, mẫu được nghiền hoặc tách thành từng tế bào trước (homogenize hoặc dissociate). Sau đó màng tế bào bị phá vỡ (lysis) để các phân tử bên trong, gồm protein, đi ra dung dịch. Dung dịch thu được gọi là lysate. Ngoài protein, lysate còn chứa lipid, carbohydrate (đường) và các chất chuyển hoá (metabolite).

2. Đo lượng protein: thường dùng một bộ kit thương mại như BCA assay. Lượng cần thay đổi rất rộng, từ nanogram đến milligram, tuỳ công nghệ và ứng dụng. Với một thí nghiệm bottom-up, label-free, không nhắm trước protein nào, khối lượng một mẫu chạy trên máy Orbitrap thường là: 5–50 $\mu g$ protein. Việc đo này giúp đưa cùng một lượng protein của mỗi mẫu vào máy. Nếu lượng đầu vào khác nhau, cường độ đo được sẽ khác nhau vì lý do kỹ thuật, không phải sinh học.

3. Tinh sạch một phần: protein được tách khỏi lipid, đường và các phân tử khác bằng cách làm kết tủa (precipitation). Kết tủa nghĩa là thay đổi dung môi để protein không còn tan và tách ra thành chất rắn, trong khi nhiều phân tử khác vẫn tan và bị loại đi. Có nhiều cách như:
- Dùng dung môi acetone lạnh.
- Trên bề mặt rắn, như hạt (beads) hoặc màng lọc.
- Trong hỗn hợp hai pha nước-methanol-chloroform.

    Sau đó protein được rửa và hoà lại vào một dung dịch đệm (buffer) gốc nước.

4. Trong tế bào, protein gập thành hình 3 chiều. Biến tính (denaturation) là làm protein duỗi ra thành chuỗi, thường bằng urea và/hoặc một chất tẩy (detergent) như sodium deoxycholate (DOC). Bước này có thể làm sau khi tinh sạch, hoặc ngay trong lúc phá tế bào.

    Giải thích rõ hơn về cơ chế "duỗi thẳng" protein: Cysteine (C) có nhóm thiol (SH). Hai cysteine có thể nối nhau qua một liên kết giữa hai nguyên tử lưu huỳnh, gọi là cầu disulfide (S-S) (bài 1). Cầu này có thể nối hai đoạn xa nhau của cùng một chuỗi, hoặc nối hai chuỗi khác nhau, tạo nên cấu trúc 3D của protein.  Khử và alkyl hoá gồm hai phản ứng liên tiếp:
    - Khử (reduction): cắt cầu S-S thành hai nhóm -SH riêng. Hoá chất thường dùng là DTT hoặc TCEP.
    - Alkyl hoá (alkylation): gắn một nhóm hoá học vào mỗi nhóm -SH, thường dùng iodoacetamide (IAA). Nhóm -SH trở thành thioether (-S-R), không còn phản ứng nữa. Cần phải làm như vậy vì nếu để -SH tự do, chúng có thể bị oxy hoá hoặc nối lại thành S-S. Sau bước này, protein “trơ về mặt hoá học” (chemically inert). Khi IAA gắn nhóm carbamidomethyl (C2H3NO) vào cysteine, làm mỗi cysteine nặng thêm khoảng 57,02 Da. Vì gần như mọi cysteine đều bị gắn, phần mềm tìm kiếm thường khai báo đây là biến đổi cố định (fixed modification) trên C. Khai báo sai thì các peptide chứa cysteine sẽ không được nhận diện.

5. Digestion là thuỷ phân (hydrolysis) một số liên kết peptide: phá liên kết bằng cách thêm lại một phân tử nước, ngược với phản ứng tạo liên kết ở amino acid. Enzyme làm việc này gọi là protease. Phổ biến nhất là LysC và trypsin, dùng cùng lúc hoặc lần lượt, ở 37 °C, tổng thời gian ít nhất 1 giờ và thường hơn 14 giờ.
- Trypsin cắt liên kết peptide ngay sau K (lysine) hoặc R (arginine), tức về phía đầu C của K/R. Hiệu quả giảm trong một số trường hợp, đặc biệt khi K/R đứng ngay trước P (proline).
- LysC chỉ cắt sau K. Nó cắt hiệu quả ở một số vị trí mà trypsin cắt kém, ví dụ K nằm cạnh các residue có tính axit. LysC cũng bền hơn trypsin trong điều kiện biến tính.

    Có nhiều lý do sử dụng 2 loại enzyme này ngoài việc chúng hiệu quả:
    - Chúng chỉ cắt sau K và R, nên số peptide có thể sinh ra ít. Số ứng viên cần xét khi tìm kiếm trong cơ sở dữ liệu vì thế cũng ít.
    - K và R xuất hiện thường xuyên trong protein, nên peptide sinh ra có độ dài phù hợp với máy khối phổ.
    - Hầu hết peptide chứa K hoặc R, hai amino acid có pKa cao, nên peptide dễ mang điện dương.
    Mạch bên của K (pKR khoảng 10,5) và R (khoảng 12,5) giữ H⁺ trong dung dịch axit. Cộng với nhóm amino ở đầu N, một peptide kết thúc bằng K/R thường có ít nhất hai vị trí mang điện dương. Điều này phù hợp với việc peptide từ trypsin hay xuất hiện ở dạng +2 trong ESI.

6. Loại bỏ các tạp chất ngoài protein: một phần thường đã bị loại khi kết tủa protein ở bước 3. Riêng sodium deoxycholate (DOC) có thể được loại sau khi cắt, bằng cách hạ pH rồi ly tâm. Phương pháp hay được sử dụng là: làm sạch bằng SPE (solid-phase extraction). Dung dịch peptide được cho chảy qua một lớp vật liệu rắn phủ C18, bằng ly tâm hoặc hút chân không. Các dung dịch khác nhau được dùng lần lượt để giữ peptide lại (trapping), rửa (washing) và đẩy peptide ra (elution). Bước này còn gọi là desalting vì nó loại muối của dung dịch đệm. Muối làm hỏng quá trình ion hoá và làm giảm tín hiệu.

    Cơ chế: C18 là chuỗi 18 nguyên tử carbon gắn trên bề mặt rắn, có tính kỵ nước. Khi dung dịch chủ yếu là nước, peptide bám vào C18 nhờ phần kỵ nước của chúng. Muối mang điện và ưa nước nên không bám và bị rửa trôi. Sau đó, một dung dịch có nhiều acetonitrile (dung môi hữu cơ) làm peptide rời C18. Cột LC chạy ngay trước máy cũng dựa trên nguyên lý này.

    Dung dịch sau SPE được làm bay hơi, rồi peptide được hoà lại vào một dung dịch tương thích với LC-MS/MS. Ví dụ: nước tinh khiết loại dùng cho HPLC, có 0,1% axit formic và 3-5% acetonitrile. Axit formic cung cấp H⁺ để peptide mang điện trong ESI (bài 1).

# **2. HPLC và quá trình ion hóa peptide**
Mẫu được đẩy qua cột HPLC (high-performance liquid chromatography) bằng một gradient dung môi lập trình sẵn. Gradient là hỗn hợp dung môi có thành phần thay đổi trong suốt lần chạy. Một lần chạy thường dài 30-180 phút. Cột LC sẽ gồm 2 nhóm chất. Pha tĩnh (stationary phase) là vật liệu nằm cố định trong cột. Pha động (mobile phase) là dung môi chảy qua cột, mang theo peptide. Trong proteomics, HPLC gần như luôn chạy ở chế độ pha đảo (reversed-phase, vì nó ngược lại với sắc ký pha thường cổ điển là pha tĩnh phân cực - ưa nước, pha động không phân cực - kỵ nước). Pha tĩnh kỵ nước, thường là hạt silica phủ chuỗi hydrocarbon thẳng dài 18 carbon, gọi là C18. Pha động là hỗn hợp của hai dung dịch, mỗi dung dịch có một bơm riêng:
- Buffer A (gốc nước): thường là nước có 0,1% axit formic.
- Buffer B (hữu cơ): thường là acetonitrile có khoảng 0,1% axit formic và 5% nước. Acetonitrile, viết tắt là ACN hoặc MeCN, công thức hóa học CH3CN là một dung môi hữu cơ lỏng, không màu, tan hoàn toàn trong nước và là dung môi hữu cơ phổ biến nhất trong HPLC pha đảo và proteomics. Phân tử acetonitrile đủ phân cực để trộn lẫn hoàn toàn với nước ở mọi tỷ lệ, nhưng lại kém phân cực hơn nước nhiều nên "lôi" được các peptide kỵ nước rời khỏi cột C18.

Peptide được tách một phần theo mức kỵ nước. Đầu lần chạy, pha động chủ yếu là nước, nên peptide bám vào C18 nhờ phần kỵ nước của chúng. Gradient tăng dần tỉ lệ acetonitrile. Peptide ít kỵ nước (ưa nước) rời cột trước, peptide kỵ nước hơn cần nhiều acetonitrile hơn nên rời cột sau. Thời điểm một peptide rời cột là retention time (RT).

Peptide từ protein não chuột, cắt bằng trypsin và LysC, lượng 0,5 µg. Máy Orbitrap Eclipse gắn hệ EASY-nLC 1200, phương pháp 60 phút. Gradient tuyến tính từ 4% đến 33% buffer B trong buffer A, với:
- Buffer A = 95% nước + 5% acetonitrile + 0,1% axit formic.
- Buffer B = 95% acetonitrile + 5% nước + 0,1% axit formic.

Trong 60 phút, pha động đi từ khoảng 9% lên khoảng 35% acetonitrile, và peptide lần lượt rời cột trong khoảng đó. Gradient dài hơn cho máy nhiều thời gian hơn để phát hiện thêm peptide. Gradient ngắn hơn cho phép chạy nhiều mẫu hơn, và có thể tăng tín hiệu vì đỉnh sắc ký hẹp hơn. Cùng một lượng peptide ra khỏi cột trong thời gian ngắn hơn, nên nồng độ tại đỉnh cao hơn. Gradient tối ưu phụ thuộc vào cột, độ phức tạp của mẫu, máy và mục tiêu thí nghiệm.

Một ví dụ đơn giản dùng van sáu cổng (six-port valve). Các bộ phận nối với sáu cổng của van:
- Cổng 1: bộ nạp mẫu tự động (autosampler), nơi đặt các lọ mẫu.
- Cổng 2 và 5: hai đầu của vòng mẫu (sample loop), một ống nhỏ cuộn lại để chứa tạm mẫu.
- Cổng 3: cột HPLC, đặt ngay trước máy khối phổ.
- Cổng 4: các bơm gradient (bơm buffer A và buffer B).
- Cổng 6: bơm mẫu.
Van hoạt động qua hai bước:
1. Nạp mẫu vào vòng. Cổng 1 nối với cổng 2. Bơm mẫu tạo áp suất âm (hút), kéo một lượng mẫu xác định vào vòng mẫu, ví dụ 2 $\mu L$ chứa 0,1–1 $\mu g$ peptide.
2. Đẩy mẫu lên cột. Van xoay: cổng 4 nối với cổng 5, cổng 2 nối với cổng 3. Bơm gradient, vòng mẫu và cột giờ nằm trên cùng một đường. Bơm gradient tạo áp suất dương (đẩy), đẩy mẫu từ vòng lên cột. Dung dịch ra khỏi cột được phun thẳng vào máy khối phổ. Nhờ autosampler và van, máy có thể tự động nạp và chạy lần lượt cả một dãy mẫu.

Các mẫu proteome phức tạp (ví dụ người) thì kéo dài gradient. Mẫu ít phức tạp thì dùng gradient ngắn. Một trong những đối tượng khó đo nhất trong proteomics là huyết tương (plasma). Huyết tương là mẫu lâm sáng quan trọng và phản ánh tình trạng sức khỏe của toàn bộ cơ thể trong thời gian thực. Huyết tương có sự chênh lệch nồng độ protein cực kỳ lớn (các peptide thường tập trung dày đặc ở khoảng 10-35% Acetonitrile) thì cần điều chỉnh gradient (có thể nồng độ ACN không phải là tăng tuyến tính nữa mà là tăng phi tuyến, cho %ACN tăng rất chậm ở đoạn 10-35%).

Trong proteomics, HPLC thường chạy ở lưu lượng nanolit mỗi phút (nanoLC). Nguồn ion tương ứng được gọi là NSI (nanospray ionization). Khi gradient chạy, các peptide đã tách một phần được phun liên tục vào máy. LC và ion hoá diễn ra cùng lúc: peptide vừa rời cột là vào nguồn ion ngay. Cấu hình vật lý
1. Đầu cột HPLC hướng thẳng vào mặt trước máy khối phổ, cách một khoảng nhỏ, ví dụ 0.5–5 mm.
2. Một điện cực nối với máy được đặt trong đường dẫn chất lỏng, ở đâu đó trước đầu cột. Điện cực này tạo một hiệu điện thế qua khe hở giữa đầu cột và máy.
3. Dưới tác dụng của điện áp, các giọt lỏng tích điện chứa peptide được phun ra từ đầu cột.
4. Peptide mất gần hết dung môi (desolvation) trước khi vào ống mao quản (capillary) của máy. Ống này được nung nóng để hoàn tất việc loại dung môi.
5. Bên trong máy, trường điện từ dẫn hướng và hội tụ chùm ion đi về phía trước.
Cơ chế giọt nhỏ dần rồi tách đôi là: dung môi bay hơi làm giọt co lại và mật độ điện tích tăng. Khi lực đẩy Coulomb vượt sức căng bề mặt, giọt tách thành giọt nhỏ hơn, cho đến khi ion peptide thoát ra pha khí. Khả năng thành ion ở pha khí (ionizability) khác nhau rất nhiều giữa các peptide. Peptide ion hoá kém sẽ không được phát hiện. Phân tử trung hoà không bị trường điện từ dẫn hướng, nên bay lạc và bị mất, ví dụ ngay khi mất dung môi hoặc tại khúc quanh đầu tiên trong đường bay. Vì vậy, cường độ chỉ so sánh được giữa các mẫu cho cùng một peptide, không so sánh được giữa hai peptide khác nhau.

Mỗi trạng thái điện tích được gọi là một precursor khác nhau của cùng một peptide. Trong dữ liệu, một peptide có thể xuất hiện thành hai hoặc ba precursor, và phần mềm phải gộp chúng lại.

Các chú ý khi tích hợp dữ liệu:
- Retention time không cố định giữa các lần chạy. Cùng một peptide có thể rời cột ở thời điểm hơi khác nhau giữa hai lần chạy. Cần phải giải quyết bài toán căn chỉnh chromatogram (alignment) trước khi so sánh đỉnh cùng m/z và RT.
- RT giữa các project không so sánh trực tiếp được. Mỗi project dùng cột, gradient và độ dài lần chạy riêng, nên ta cần phải ghi lại độ dài gradient và loại cột trong metadata.
- Peptide ion hoá kém sẽ không xuất hiện. Phần giá trị thiếu này phụ thuộc vào tính chất của peptide, không phải ngẫu nhiên.
- Cường độ chỉ so sánh được cho cùng một peptide. Hai peptide có cùng lượng thật có thể cho tín hiệu khác nhau nhiều lần.
- Một peptide có thể là nhiều precursor. Mỗi trạng thái điện tích là một dòng riêng ở mức precursor, và cần được gộp khi tính định lượng peptide. Cùng 1 precursor cũng có thể có RT khác nhau.
- Sự trôi của cột và máy là một nguồn batch effect. Ngẫu nhiên hoá thứ tự tiêm và dùng peptide QC giúp phát hiện và giảm ảnh hưởng này.

# **3. Thiết kế thí nghiệm**

(Mục này được tham khảo từ slide 2 của workshop về mass spectrometry của Canada) Replicate là điều kiện để kết quả có giá trị thống kê. Có ba loại, khác nhau ở bước nào được lặp lại:
- Biological replicates: dùng các mẫu sinh học khác nhau của cùng một điều kiện: nhiều người, nhiều con vật, nhiều lần nuôi cấy tế bào. Loại replicate này đo biến thiên sinh học giữa các cá thể.
- Technical replicates: dùng cùng một mẫu sinh học, lặp lại toàn bộ các bước xử lý (chuẩn bị mẫu và chạy LC-MS). Loại replicate này đo biến thiên của toàn bộ quy trình.
- Analytical replicates: dùng cùng một mẫu đã xử lý, tiêm vào máy LC-MS nhiều lần. Loại replicate này đo biến thiên của riêng hệ thống LC-MS.

Thường thì biến thiên analytical < technical < biological. Với máy LC-MS hiện nay, biến thiên kỹ thuật nhỏ hơn nhiều so với biến thiên sinh học. Vì vậy:

Replicate analytical và technical thường không cần thiết cho một nghiên cứu sinh học, chỉ cần khi tối ưu protocol hoặc so sánh các phương pháp với nhau. Replicate sinh học là bắt buộc khi muốn tìm protein thay đổi giữa các điều kiện (differential expression). Trong một thí nghiệm, số lượng replicate sinh học cần thiết phụ thuộc vào mức biến thiên của loại mẫu:
- Người (chế độ ăn, lối sống khác nhau): biến thiên rất mạnh, nên có ít nhất 10 replicate
- Động vật nuôi trong phòng thí nghiệm (cùng chế độ ăn, cùng dòng): nên có ít nhất 5 replicate
- Tế bào nuôi cấy (cùng một dòng ban đầu): nên có ít nhất 3 replicate.

Với các nghiên cứu tiền lâm sàng và lâm sàng, nên dùng power analysis để tính chính xác số mẫu cần cho mức ý nghĩa thống kê mong muốn. Khi thiết kế, cần tránh các yếu tố gây nhiễu khác (confounding factors). Một thí nghiệm bị confounding khi không thể tách tác động của hai nguồn biến thiên khác nhau. Một ví dụ là: nhóm đối chứng toàn chuột cái, nhóm điều trị toàn chuột đực. Nếu một protein khác nhau giữa hai nhóm, ta không biết đó là do điều trị hay do giới tính. Hai yếu tố trùng khít nhau, nên không phương pháp thống kê nào tách được chúng. Cách tránh trường hợp này là: chia đều các cá thể vào mỗi nhóm điều kiện theo các yếu tố có thể gây nhiễu, như giới tính, tuổi, BMI hay thuốc đang dùng. Với người làm dữ liệu, confounding có một dạng rất cụ thể. Trong mô hình tuyến tính, nếu cột "điều trị" và cột "giới tính" trong ma trận thiết kế giống hệt nhau, ma trận bị thiếu hạng (rank-deficient). Hệ số của hai biến không ước lượng riêng được.

Một điều khác cần lưu ý là cần ngẫu nhiên hóa thứ tự các sample được đo (Burger, Bram et al. Journal of proteome research vol. 20,1 (2021): 122-128) do sự suy giảm độ nhạy. Sự suy giảm độ nhạy (hoặc suy giảm tín hiệu - signal dift) là tình trạng khả năng phát hiện của hệ thống LC-MS bị yếu dần đi theo thời gian chạy, khiến cùng một lượng chất nhưng đo ở các mẫu sau lại cho cường độ tín hiệu thấp hơn hẳn so với các mẫu đo lúc đầu. Các nguyên nhân có thể làm suy giảm độ nhạy là:
- Bẩn cột sắc ký (Column fouling): các tạp chất, lipid hoặc mảnh protein không rửa trôi hết bám dần vào hạt nhồi cột, làm giảm khả năng tách và khiến đỉnh tín hiệu bị bè, thấp đi.
- Bẩn nguồn ion hóa (Ion source contamination): cặn mẫu và muối bám quanh đầu kim phun (emitter) hoặc cổng vào máy khối phổ, làm cản trở quá trình tạo ion và hút ion vào máy.
- Lão hóa/bão hòa đầu dò (Detector fatigue): đầu dò của máy MS hoạt động liên tục trong thời gian dài bị giảm hiệu suất khuếch đại tín hiệu.

Nếu chạy hết nhóm này rồi mới đến nhóm kia, sự trôi có thể làm giảm hoặc phóng đại lượng thật của một protein. Vấn đề càng lớn khi số mẫu càng nhiều. Xét 1 ví dụ đơn giản có 10 mẫu nhóm A, 10 mẫu nhóm B. Nếu ta chạy 10 mẫu nhóm A rồi 10 mẫu nhóm B, thì nhóm B luôn chạy khi máy đã yếu hơn, nên khác biệt quan sát được bị méo. Tuy nhiên, nếu chỉ ngẫu xáo trộn cả 20 mẫu một cách hoàn toàn, một lần xáo cụ thể vẫn có thể lệch, ví dụ dồn nhiều mẫu nhóm A về cuối. Cách tốt nhất là ngẫu nhiên theo khối (block). Ta chia các sample thành 10 khối, mỗi khối có 1 mẫu mỗi nhóm; xáo thứ tự các khối và thứ tự trong mỗi khốí. Lúc này sự suy giảm tín hiệu được chia đều nhất giữa hai nhóm

# **4. Kiểm soát chất lượng**

Khi chạy mẫu thật, bạn không biết đáp án đúng, nên không phân biệt được một tín hiệu thấp là do sinh học hay do máy đang có vấn đề. QC giải quyết việc này bằng cách đo thêm những thứ mà bạn đã biết trước kết quả. Nếu kết quả đo của chúng lệch khỏi giá trị mong đợi, thì lỗi nằm ở quy trình kỹ thuật, không phải ở sinh học. Có nhiều cách QC, nhưng khác nhau chính ở hai điểm: được chạy riêng hay được trộn vào mẫu thật, và được thêm vào ở bước nào.
- Cách 1 - chạy riêng, xen kẽ khi đo: Cytochrome C là một protein nhỏ. Người ta cắt sẵn nó thành khoảng 10 peptide đã biết. Cứ sau 12 mẫu thật, máy chạy một lần mẫu này.Mỗi lần chạy, 10 peptide phải ra ở cùng retention time và với cùng cường độ. Nếu retention time lệch dần, cột hoặc gradient đang thay đổi. Nếu cường độ giảm dần, độ nhạy của MS đang giảm. "Longitudinal monitoring" nghĩa là theo dõi các con số này theo thời gian.
- Cách 2 - chạy riêng, trước và sau khi đo: dùng HeLa, một dòng tế bào người rất phổ biến. Khi cắt ra, nó là một hỗn hợp phức tạp, giống một mẫu thật. Mẫu này được chạy một lần trước và một lần sau mỗi dãy mẫu (sequence), tức một loạt mẫu chạy liên tiếp. Chỉ số theo dõi là số protein nhận diện được. Nếu lần chạy sau thấp hơn hẳn lần chạy trước, máy đã yếu đi trong lúc chạy dãy. So với CytoC: CytoC đơn giản nên cho số đo chính xác từng peptide. HeLa cho biết máy hoạt động thế nào trên một mẫu thực tế.
- Cách 3 - chạy chung, trộn vào trước khi cắt: dùng protein enolase của nấm men trộn vào mọi mẫu, trước khi cắt bằng enzyme. 16 ng enolase được thêm vào mỗi mẫu. Enolase là protein của nấm men, không có trong mẫu người, nên mọi peptide enolase đo được đều chắc chắn đến từ phần thêm vào. Lượng thêm vào giống nhau ở mọi mẫu, nên tín hiệu enolase phải giống nhau. Nếu một mẫu có tín hiệu enolase thấp, bước cắt protein hoặc bước xử lý của mẫu đó có vấn đề.
- Cách 4 - chạy chung, trộn vào sau khi cắt: peptide chuẩn PRTC (15 peptide) hoặc ProCal (40 peptide) sẽ được trộn vào mọi mẫu, sau khi cắt. Đây là các peptide tổng hợp, được thêm vào ngay trước khi chạy LC-MS. Vì thêm vào sau bước cắt, chúng chỉ kiểm tra phần LC-MS của từng mẫu.
- Cách 5 - một mẫu "trung bình", chạy cùng các mẫu thật: lấy một ít từ mỗi mẫu thật rồi trộn lại thành một mẫu. Mẫu này được xử lý và chạy cùng lúc với các mẫu thật. Vì các loại protein của các mẫu trung bình luôn giống hệt nhau, mọi khác biệt giữa các lần đo mẫu gộp đều là biến thiên kỹ thuật. Ưu điểm so với CytoC và HeLa là mẫu gộp chứa đúng những protein có trong thí nghiệm của bạn.

# **5. Định lượng: label-free, SILAC và TMT**

Tín hiệu của detector liên quan đến lượng chất, và các mẫu phải phân biệt được với nhau. Có hai cách làm cho mẫu phân biệt được:
- Gắn nhãn: tạo khác biệt khối lượng giữa các mẫu, trộn các mẫu lại và chạy chung một lần. Cách này giúp giảm sai lệch phân tích, nhưng rất phức tạp, tốn kém và giới hạn số mẫu.
- Label-free: chuẩn bị và chạy riêng từng mẫu, rồi so sánh giữa các lần chạy. Cách này rẻ, đơn giản nhưng lại có nguy cơ biến thiên giữa các lần chạy.

SILAC (stable isotope labeling by amino acids in cell culture) đưa amino acid "nặng" vào môi trường nuôi cấy tế bào. Thường dùng arginine hoặc lysine chứa đồng vị nặng như 13C, 15N hoặc 2H. Tế bào dùng các amino acid này để tạo protein, nên protein mang nhãn ngay từ khi được tổng hợp.Peptide nặng và peptide nhẹ có cùng hành vi khi chạy LC và khi ion hoá, nhưng khác khối lượng. Trong MS1, mỗi peptide xuất hiện thành một cặp peak, và tỉ lệ cường độ giữa hai peak cho biết tỉ lệ lượng giữa hai mẫu. SILAC chỉ so sánh được 2–3 mẫu cùng lúc, và chỉ làm được với tế bào nuôi cấy.

- Ví dụ: lysine nặng loại "Lys8" có 6 nguyên tử 13C và 2 nguyên tử 15N, nặng hơn lysine thường khoảng 8014 Da. Một peptide có một lysine:, ở điện tích z = 1, hai peak cách nhau khoảng 8014 trên trục m/z. Ở z = 2, hai peak cách nhau khoảng 8014 / 2 = 4007.
- Tương tự, arginine nặng "Arg10" (6 13C, 4 15N) nặng thêm khoảng 10008 Da. Vì trypsin cắt sau K và R, hầu hết peptide đều chứa đúng một nhãn ở đầu C.

iTRAQ và TMT gắn nhãn vào các nhóm NH2 của peptide, tức chuỗi bên của lysine và đầu N. Mọi nhãn trong một bộ có cùng tổng khối lượng (isobaric). TMT hiện tại của ThermoFisher được tối đa 18 mẫu. Quy trình:
- Gắn một nhãn khác nhau cho mỗi mẫu.
- Trộn tất cả các mẫu lại.
- Trong MS1: cùng một peptide từ mọi mẫu chỉ cho một peak, vì các nhãn nặng bằng nhau.
- Trong MS2: khi bẻ vỡ, mỗi nhãn giải phóng một reporter ion có khối lượng riêng cho từng mẫu.
- Định lượng bằng cách đo cường độ các reporter ion.

Một trường hợp có thể xảy ra là: khi máy chọn một precursor để bẻ vỡ, các peptide khác có m/z gần đó cũng bị chọn theo. Reporter ion của chúng trộn vào, kéo tỉ lệ đo được về 1:1. MS3, và các cải tiến SPS và RTS, giảm hiện tượng này.
1. MS3: sau khi bẻ vỡ precursor (MS2), máy chọn một mảnh và bẻ vỡ thêm lần nữa để đo reporter ion. Cách này giảm nhiễu chéo và tăng độ chính xác rất nhiều. Nhưng chỉ lấy một mảnh nên tín hiệu reporter yếu hơn, và thêm một loại phổ làm máy chậm hơn, nên nhận diện được ít protein hơn.
2. SPS (synchronous precursor selection): chọn nhiều mảnh cùng lúc để bẻ vỡ trong MS3, cộng dồn tín hiệu reporter. Cải tiến này khắc phục vấn đề tín hiệu yếu.
3. RTS (real-time search): tìm kiếm trong lúc máy đang chạy, để bỏ qua MS3 cho các ion không phải peptide hoặc là chất nhiễm. Cải tiến này giảm một phần vấn đề tốc độ.

Kết hợp lại, RTS-SPS-MS3 định lượng chính xác hơn MS2 mà vẫn nhận diện được số protein tương đương. FAIMS giúp tăng độ chính xác cho cả MS2 lẫn MS3.
