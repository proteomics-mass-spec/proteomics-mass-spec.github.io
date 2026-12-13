---
layout: post
title: Mass spectrometry proteomics data
status: ongoing
categories: biology
author: exma23
---
# **1. Sinh học**
Theo Central Dogma, thông tin di truyền được dịch chuyển như sau: từ 1 đoạn genome, sau đó biến đổi thành transcript, sau đó được xử lý trong nhân (eukaryotes) để tạo ra mRNA. mRNA sau đó ra khỏi nhân, được ribosome dịch sang chuối protein, hay còn biết tới như là chuỗi polypeptide. Mỗi protein ban đầu là một chuỗi thẳng, sau nhiều biến đổi hậu dịch (post-translational changes) thì trở nên gấp cuộn và có một cấu trúc 3D nhất định để thực hiện các chức năng hóa học khác nhau. Các biến đổi hậu dịch (post-translational modification) có thể kể đến như là: phospho hóa, acetyl hóa, glycoser hóa, ubitiquin hóa,... Chỉ khi protein từ một chuỗi thẳng cuộn gấp thành cấu trúc 3D thì mới có thể hoạt động được.

Protein được hình thành nhờ các amino-acid liên kết lại với nhau. Mỗi amino acid sẽ gồm 1 đầu NH2 (nhóm amino) và 1 đầu COOH (nhóm carboxyl) và mạch bên (side chain, ký hiệu R). Liên kết peptide được hình thành khi đầu NH2 của amino acid này liên kết với đầu COOH của amino acid khác. Một chuỗi polypeptide - hay 1 protein thì sẽ có 2 đầu: đầu NH2 (amino terminus) và đầu COH (carboxyl terminus). Phần còn lại của 1 amino acid (ngoài các liên kết) gọi là residue. Vì mỗi residue đã mất một phân tử nước, khối lượng resisdue nhỏ hơn khối lượng amino acid tự do khoảng 18 Da. Quy ước luôn viết trình tự từ đầu N đến đầu C.

Mạch bên thì khác nhau giữa các amino acid, ví dụ: mạch bên của glycine chỉ là nguyên tử H, còn trytophan có mạch lớn nhất với 2 vòng. Phân tích toàn bộ protein của một tế bào trong một thí nghiệm gần như là không thể vì các protein có các đặc tính khác nhau, ví dụ: protein màng sẽ kỵ nước, còn protein trong bào tương lại ưa nước. Một dung dịch hòa tan tốt nhóm protein này thường làm nhóm kia kết tủa.

# **2. Hóa học**
Mỗi nguyên tố hóa học là 1 nguyên tử với khối lượng, số proton, electron khác nhau. Một nguyên tử có số proton, neutron, electron khác nhau. Proton, neutron là có khối lượng bằng nhau và bằng 1 Da (Dalton), còn khối lượng electron nhỏ nên gần như không được xét đến. Các nguyên tố hóa học được phân biệt với nhau bằng số lượng proton(ví dụ Cacbon có 12 proton, Nitron có 14 proton). Đồng vị (isotope) là các nguyên tố  có khối lượng khác nhau, chủ yếu do lệch số lượng neutron, ví dụ như Cacbon có đồng vị C13 là phổ biến nhất (1.1%), sau C12 (98.9%).

Vì một protein có số lượng amino acid rất nhiều, nên xác suất xuất hiện ít nhất 1 nguyên tử C13 cũng không quá nhỏ. Trong khối phổ, đỉnh đồng vị (monoisotopic peak) là đỉnh đồng nhất của 1 phân tử protein, chỉ gồm các nguyên tử đơn vị nhẹ nhất. Theo quy ước, khối lượng peptide được lấy từ peak này. Với peptide lớn hay có nhiều amino acid, đỉnh này có thể có tín hiệu rất yếu nên các phần mềm định lượng có thể phải dùng đỉnh khác hoặc là tính tâm cả cụm (isotope envelope).

Nhóm ion hóa (ionizable group) là những nhóm nguyên tử trên phân tử có khả năng cho đi hoặc nhận thêm ion H+ (proton) tùy thuộc vào độ pH của môi trường xung quanh. Khi cho hoặc nhận H+, nhóm này sẽ thay đổi điện tích của nó (từ trung hòa sang mang điện tích âm/dương hoặc ngược lại). Ví dụ:
- Nhóm có tính axit (thường nhường H+): ví dụ như nhóm cacboxyl (COOH). Khi mất đi một H+, nó biến thành dạng mang điện tích âm (COO-).
- Nhóm có tính bazo (thường nhận H+): ví dụ như nhóm amin (NH2). Khi nhận thêm một H+, nó biến thành dạng mang điện tích dương (NH3+). Ngược lại, khi môi trường thiếu H+, nhóm NH3+ sẽ nhả H+ để quay về dạng NH2

Mỗi nhóm ion hóa có một giá trị pKa, cho biết pH mà tại đó một nửa số lượng nguyên tử thuộc nhóm ion hóa đó sẽ mất H+ (khi pH lớn hơn pKa, các nguyên tử thường đã mất H+, khi pH nhỏ hơn pKa, nhóm thường còn giữ H+):
- Nhóm carboxyl có pKa dưới 2.5. Ở pH 7, các nguyên tử thuộc nhóm này gần như luôn mất H+ và mang điện âm (COO-).
- Nhóm amino có giá trị khoảng 9 trở lên. Ở pH 7, nó vẫn giữ H+ và mang điện dương (NH3+).

Vì vậy, ở pH 7, amino acid có cả điện dương và âm, nên tổng điện tích bằng 0. Dạng này gọi là ion lưỡng cực (zwitterion). Điểm đẳng điện (pI) là pH mà điện tích tổng của amino acid bằng 0. Với amino acid khoogn có nhóm mang điện ở mạch bên, pI khoảng 5-6. Một số mạch bên mang điện quan trọng:

| Amino acid | Điện tích ở pH 7 | pKR (từ bài giảng) |
|---|---|---|
| Lysine (K) | Dương (+) | 10,5 |
| Arginine (R) | Dương (+), rất mạnh | 12,5 |
| Histidine (H) | Gần như trung hoà | Khoảng 6 |

pKR là pKa của mạch bên. Chênh lệch 2 đơn vị pKa giữa arginine và lysine nghĩa là arginine có tính bazo mạnh hơn khoảng 100 lần. Histidine chỉ mang điện tích dương khi pH thấp hơn khoảng 6.
- Một số amino acid kỵ nước là: valine, leucine, alanine, methionine và tryptophan (có vòng).
- Có nhóm hydroxyl (OH): serine, threonine, tyrosine. Đây là các vị trí phospho hóa phổ biến.
- Cytesine có nhóm thiol (SH): 2 cystesine có thể tạo liên kết disulfide (S-S), giúp giữ cấu trúc protein.

# **3. Vật lý**
Máy khối phổ có ba phần chính, cộng thêm một bộ số hóa:
- Nguồn ion (ion source): biến peptide trung hòa thành ion mang điện và đưa chúng vào pha khí.
- Bộ phân tích khối lượng (mass analyzer): dùng điện trường hoặc từ trường để phân loại ion.
- Detector: đếm ion và chuyển thành tín hiệu điện.
- Bộ số hóa (digitizer): chuyển tín hiệu điên liên tục thành các điểm số rời rạc.

Một ion có điện tích $q = z \times e$, trong đó $e \approx 1,6 \times 10^{-19}$ C là điện tích nguyên tố và $z$ là số điện tích. Khi đặt trong điện trường $E$, ion chịu lực $F = qE$. Theo định luật Newton, gia tốc là $a = F/m = zeE/m$. Vì vậy, hai ion cùng khối lượng nhưng khác $z$ sẽ được gia tốc khác nhau. Ion có $z = 2$ được gia tốc gấp đôi ion có $z = 1$. Máy không đo trực tiếp khối lượng $m$, mà đo tỉ lệ $m/z$. Với peptide có khối lượng trung hoà $M$, nhận $z$ proton, ta có: $m/z = \frac{M + z \times 1,007}{z}$. Cùng một peptide có thể xuất hiện ở nhiều vị trí $m/z$ khác nhau. Vì vậy, bạn cần biết điện tích $z$ để suy ra khối lượng $M$.

Các bộ phận phân tích khối lượng đều hoạt động trong chân không cao. Lý do là ion cần bay một quãng đường đủ dài mà không va vào phần tử khí. Nếu va chạm, quỹ đạo sẽ bị lệch và ion có thể biến mất. Vì vậy, nguồn ion phải chuyển tử dung dịch vào chân không mà vẫn giữ được ion. Có 2 cách đưa peptide vào pha khí:
- MALDI (matrix-assisted laser desorption/ionization): mẫu sẽ được trộn với matrix, một phân tử axit nhỏ hấp thụ tốt tia UV. Hỗn hợp được đặt lên một bản kim loại. Laser UV bắn vào, matrix hấp thụ năng lượng và bốc hơi mạnh, kéo maaxi theo vào pha khí (desorption). Matrix là axit nên nó sẽ cho peptide các proton (ionization). Hầu hết các peptide nhận một proton, tức điện tích 1+
- ESI (electrospray ionization): kỹ thuật này sử dụng dung dịch peptide, có thêm axit formic để cung cấp H+ được bơm qua một kim nhỏ. Giữa kim và đầu vào máy có hiệu điện thế khoảng 3-5kV. Dòng khí nito giúp phun dung dịch thành các giọt rất nhỏ mang điện (đoạn này không cần hiểu quá sâu). Khi dung môi bay hơi, giọt co lại và mật độ điện tích tăng. Khi lực đẩy Coulomb (lực tĩnh điện: trái dấu hút nhau, cùng dấu đẩy nhau) giữa các điện tích cùng dấu vượt sức căng bề mặt, giọt tách thành giọt nhỏ hơn. Cuối cùng, ion peptide được đẩy ra khỏi giọt và đi vào pha khí.

Một điểm khác biệt quan trọng: trong ESI, peptide dài có thể nhận nhiều proton (+2, +3, +4...), còn MALDI thường cho +1. ESI cũng dễ ghép với LC vì tạo dòng liên tục, nên ngày nay được dùng phổ biến hơn. Điều này khiến một peptide cho nhiều peak ở các m/z khác nhau, và phần mềm phải hiểu điện tích để ghép chúng lại.

Trên thực tế, máy đo một quần thể gồm vài nghìn đến vài chục nghìn bản sao của cùng một peptide. Mỗi lần đo có dao động ngẫu nhiên, nên kết quả là một phân bố nhỏ quanh giá trị thật. Đơn vị m/z còn được ký hiệu là Th. Máy có độ phân giải cao tách được từng peak đồng vị. Máy đơn giản chỉ thấy một khối lớn. Khoảng cách giữa các peak đồng vị trong m/z là 1/z, vì C-13 thêm 1 Da vào khối lượng:
- z = 1: cách nhau 1,0
- z = 2: cách nhau 0,5
- z = 3: cách nhau 0,33
- z = 4: cách nhau 0,25

Từ khoảng cách này, ta sẽ đọc được điện tích từ phổ. Cách đo được điện tích như sau:
- Một ion đập vào bản kim loại đầu tiên và bật ra vài electron. Các electron này được tăng tốc bởi hiệu điện thế khoảng 20 V và đập vào bản thứ hai, bật ra thêm electron. Quá trình lặp lại qua nhiều bản, số electron tăng theo cấp số nhân. Nhờ vậy, một ion có thể tạo ra dòng electron đo được.
- Detector cũng bị mòn: mỗi lần đập làm giảm bề mặt bản kim loại, nên độ nhạy giảm theo thời gian. Khi thay detector mới, tín hiệu tăng trở lại. Vì vậy, nếu phân tích dữ liệu theo thời gian, cần phải chuẩn hoá để loại bỏ hiệu ứng này.

Đường đáp ứng cho biết đầu ra thay đổi thế nào khi đầu vào thay đổi: trục Ox mô tả số ion đi vào detector trong một đơn vị thời gian, ký hiệu $I_{\text{in}}$, trục Oy mô tả tín hiệu điện đo được ở đầu ra, ký hiệu $S_{\text{out}}$. Hàm $S_{\text{out}} = f(I_{\text{in}})$ mô tả quan hệ đó.
Nếu detector tuyến tính, $S_{\text{out}} = g \times I_{\text{in}}$, với $g$ là hệ số khuếch đại. Đồ thị là đường thẳng đi qua gốc. Gấp đôi $I_{\text{in}}$ thì $S_{\text{out}}$ cũng gấp đôi, lúc này tỉ lệ đo được phản ánh tỉ lệ thật (từ bài giảng của Lennart Martens).

Detector luôn có nhiễu, kể cả khi không có ion. Tín hiệu đo được là $S_{\text{out}} = g \cdot I_{\text{in}} + b$, với $b$ là mức nhiễu nền. Khi $g \cdot I_{\text{in}}$ nhỏ hơn $b$, bạn không tách được tín hiệu khỏi nhiễu, nên đường cong gần như phẳng. Mức $I_{\text{in}}$ nhỏ nhất còn phân biệt được gọi là giới hạn phát hiện (LOD - limit of detection).

Đếm ion là một quá trình ngẫu nhiên. Ion đến detector không đều đặn mà theo quy luật ngẫu nhiên. Gọi $N$ là số ion trung bình đếm được trong một lần đo. Mỗi lần đo cho một số đếm khác nhau quanh $N$. Độ lệch chuẩn của số đếm xấp xỉ $\sqrt{N}$, nên sai số tương đối là $\frac{\sqrt{N}}{N} = \frac{1}{\sqrt{N}}$.

Ví dụ:
- $N = 4$: sai số khoảng $1/\sqrt{4} = 50\%$. Các lần đo có thể cho 2, 4 hoặc 6 ion.
- $N = 10.000$: sai số khoảng $1/\sqrt{10.000} = 1\%$.

(Nguồn: Ipsen & Ebbels (2012), "Prospects for a Statistical Theory of LC/TOFMS Data" (PMC3323824)).

Quá trình bão hòa xảy ra do quá trình các ion đi qua các detector. Mỗi ion đập vào bản đầu tiên làm bật ra một số electron. Electron này được tăng tốc bởi hiệu điện thế giữa các bản (khoảng 20 V) và nhân lên qua chuỗi bản. Nguồn cao áp cấp điện cho các bản qua một chuỗi điện trở. Khi có nhiều electron rời bản trong thời gian ngắn, dòng từ nguồn phải bù, điện áp trên điện trở giảm, và điện áp giữa các bản cũng giảm. Điện áp thấp hơn làm hệ số khuếch đại giảm, nên tín hiệu ra tăng chậm dần rồi đứng yên. (Chưa được kiểm chứng chính xác 100%. Nguồn: Wiza (1979), “Microchannel Plate Detectors”, Nuclear Instruments and Methods 162, trang 587–601)

Đường đáp ứng gồm ba vùng:
- Dưới giới hạn phát hiện: tín hiệu quá nhỏ, detector không phản hồi rõ.
- Vùng tuyến tính: giữa giới hạn định lượng dưới và trên. Đây là vùng định lượng đáng tin.
- Bão hòa: tín hiệu vào tăng nhưng tín hiệu ra gần như đứng yên.

Khi vẽ trên trục log-log, ba vùng này thành ba đoạn: phẳng, dốc bằng 1, phẳng. Trên trục thường, đường chuyển tiếp mượt và có dạng sigmoid. Detector tạo tín hiệu liên tục, nhưng máy tính chỉ lưu các điểm số. Bộ số hóa cắt tín hiệu thành các mẫu nhỏ theo tần số lấy mẫu. Tần số càng cao thì đỉnh được tái tạo càng chính xác. Với ba điểm, bạn chỉ ước lượng hình dạng đỉnh một cách thô; với nhiều điểm hơn, hình dạng gần thực tế hơn.
# **4. Xử lý tín hiệu**

Biến đổi Fourier là:

