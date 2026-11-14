---
title: "Render test - Vietnamese + Math"
date: 2026-10-31 12:00:00 +0000
categories: test
mathjax: true
---

## Vietnamese test

Tiếng Việt với đầy đủ dấu: à á ả ã ạ ă ằ ắ ẳ ẵ ặ â ầ ấ ẩ ẫ ậ è é ẻ ẽ ẹ ê ề ế ể ễ ệ ì í ỉ ĩ ị ò ó ỏ õ ọ ô ồ ố ổ ỗ ộ ơ ờ ớ ở ỡ ợ ù ú ủ ũ ụ ư ừ ứ ử ữ ự ỳ ý ỷ ỹ ỵ đ Đ.

Trí tuệ nhân tạo và học sâu (sâu học) là những lĩnh vực đang phát triển nhanh.

## Math delimiter tests

Inline single-backslash (expected to break): \([M+2H]^{2+}\)

Inline double-backslash: \\([M+2H]^{2+}\\)

Display double-backslash: \\[ qV = \frac{1}{2}mv^2 \\]

Dollar inline: $q = ze$

Dollar display: $$ t \propto \sqrt{\frac{m}{z}} $$

## Code safety tests

Fenced code (must NOT be touched):

```
\( raw paren \) and \[ raw bracket \] and $not_math$
```

Inline code: `\( not math \)`
