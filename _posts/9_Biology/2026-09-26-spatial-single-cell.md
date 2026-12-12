---
layout: post
title: Spatial single cell
status: not_started
categories: biology
author: exma23
---

Visium: do luong cac spot => spot co nhieu celltype khac nhau
=> spot vai chuc nghin gene

What is the physical differetnce between spot-based sequencing (Visium) and single-cell/subcellular imaging (Xenium, MERSCOPE, CosMx)?

=> single cell/subcellular vai nghin gene


Spot/array capture
glass slide with printed oligo capture spots => RNA permeates out of tissues onto barcoded slide surface
=> capture duoc nhieu gene - moi spot tam 70 cell - 18-20k gene (rat nhieu)

insitu imaging - gan moi truc tiep tren mieng mo, capture theo kieu subcellular - khong gan moi vao dau 3'
subcellular gan moi truc tiep vao tung transcript 1
=> tat ca nhung dom xanh tren man hinh => tha moi cho 1 rna => so luong moi phai tha vao image thi rat nhieu + moi phai specific


400-500-6000 gene
cosmx - 19k gene

atera 18k gene - default library ben 20x


where does image alignment happen in the analysis pipeline?


before image alignment => 2 hinh cung 1 thu gi do ve cung toa do
hinh HE nam 1 lech - ve nam cung 1 vi tri voi segmentation va cell center => cell thuc te nam o dau tren mieng mo va mieng mo do nhu nao


ben canh matrix: cell x gene
- transcript file: voi moi 1 transcript - dem so diem + vi tri tung diem => capture tung mRNA  => capture tung transcript
- spatial coordinate: he toa do x,y
- cell segmentation, polygon mask

cell segmentation: tai tao lai mang te bao tren may tinh  te bao chi day 5-10micron - han che toi da nhung te bao trong len nhau


