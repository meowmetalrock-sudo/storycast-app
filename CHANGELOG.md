# CHANGELOG · Egg Novel (Trứng Gà Novel) v7.0 — Big Update

## Link chạy thật & Bản build APK

- [Egg Novel trên web](https://meowmetalrock-sudo.github.io/storycast-app/) · [APK Android v7.0](https://github.com/meowmetalrock-sudo/storycast-app/releases/download/v7.0/EggNovel-v7.apk)
- 23/12/2026 · Bản Android giữ mã ứng dụng StoryCast để cài đè. Vào Studio, dán chữ rồi chọn Lưu & Nghe Ngay để nghe nền bằng TTS hệ thống. Lưu file WAV trên Android 10 trở lên vào Download/EggNovel.
- Phiên bản phát hành dùng Ghost làm cảnh nhẹ, bỏ Cầu 3D và demo tự chạy. Ảnh truyện được nạp theo vị trí phát. Dữ liệu cá nhân lưu trên thiết bị. Các mô tả tính năng bên dưới đến từ gói v7 của tác giả.



> **Tệp bàn giao duy nhất cho AI lập trình, Designer và GitHub.** Hợp nhất toàn bộ đặc tả `Egg_Novel_Master_Spec_Final` (v3.0) lên nền tảng **StoryCast v6.2** (giữ nguyên tương thích `storycast.director.v1`, 3D WebGL Shaders, Motion Comic Multi-Image và WebCodecs MP4 Export).

---

## 1. Các hạng mục mới trong Big Update v7.0

1. **Chế độ Global Mode (Tùy chọn đọc/nghe tiếng Anh cho khán giả khu vực):**
   - Nút bật/tắt 1 chạm **`VN` / `Global`** ngay trên thanh đỉnh (và trong Hồ sơ).
   - Tự động chuyển giao diện, kho truyện, Bảng Xếp Hạng (BXH) và bộ giọng đọc TTS (`vi-VN` ↔ `en-US`/`en-GB`), có thêm bộ lọc xem song ngữ `Tất cả (VN + EN)`.
2. **Giao diện Luxury True OLED Dark Mode (`#000000`):**
   - Tối ưu 100% nền tối OLED trên toàn bộ màn hình: Trang chủ Khám phá, BXH cột ngang 3 dòng (Top 1–2–3), Trình đọc Tiểu thuyết, **Truyện Chat (bong bóng tin nhắn)**, **Khung Đoạn Bình** và **Author Editor** (xử lý dứt điểm lỗi nền trắng ở đối thủ).
   - Tìm kiếm tức thì theo tên, thể loại hoặc **`#SearchCode`** (VD: gõ `#1024` hoặc `#2001` nhảy thẳng vào truyện).
3. **Hiệu ứng số 1 — Kinetic Ghost Subtitles (One-by-One + Ghost PiP):**
   - Chữ bật từng từ một (`scale 1.20 → 1.0`, `opacity 0.22 → 1.0`, spring 120ms) đồng bộ giọng đọc kèm **Bộ Tiền Xử Lý Tiếng Việt (`VietnameseTtsNormalizer`)**: đổi số La Mã (`Chương XIV → Chương 14`), từ viết tắt (`ko/đc/nv9/vk/ck`), khoảng nghỉ `***` và đơn vị (`100km/h`, `50%`).
   - Nút **Ghost PiP trong suốt** xuất chữ có viền mỏng + bóng mềm (`stroke + shadowLayer`) đọc rõ trên mọi nền app khác, giữ nguyên 3 engine 3D WebGL (`orb3d`, `wave3d`, `circuit`), Motion Comic Multi-Image (`scene: "image"`), 3 cảnh ảnh nền (`rain`, `ink`, `cassette`), Auto-Ducking BGM và Xuất MP4 WebCodecs.
4. **Paste-to-Library Forever & Author Studio (OLED Dark Mode):**
   - Dán truyện, tài liệu học tập hoặc JSON `storycast.director.v1` + chọn nhiều ảnh / audio → lưu vĩnh viễn vào IndexedDB offline.
   - Tích hợp sẵn bộ lọc từ khóa 16+ và kiểm tra lặp cụm N-gram chống spam AI.
5. **Hệ Cấp Bậc Toàn Cầu (`Egg → Dragon God`), Tag Tu Tiên 7 Cấp, Streak Freeze/Recovery 48h & 8 Mẫu Hối Chương DistroKid:**
   - Tách riêng `Viewer_EXP` và `Author_EXP` (khó hơn 100–1000x). Bật Tag Tu Tiên hiển thị song song: `Dragon God (+halo) • Thánh Nhân tầng 7`.
   - Chuỗi Streak nhân điểm Vote (`1.0x → 1.5x → 2.0x → 3.0x`), thẻ **Streak Freeze** tự động và **Khôi phục chuỗi 48h** (giải quyết nỗi đau mất chuỗi 400 ngày).
   - Cờ tài chính tuân thủ `reward_payout_enabled = false`, `vip_enabled = false`, cấm tuyệt đối quảng cáo khi bấm Back.

---

## 2. Quy ước đường dẫn tệp cho Designer thay ảnh/video (Drop-in Ready)
Khi Designer hoàn thành ảnh bìa hoặc video loop, chỉ cần chép vào thư mục `assets/` đúng tên tệp sau là app tự nhận:
- `assets/cover-1024.jpg` — Bìa *30 Quy Tắc Sinh Tồn Tại Cổ Trạch Trạch U* (tỷ lệ 2:3, 800×1200)
- `assets/cover-1025.jpg` — Bìa *Ta Dọn Rác Ở Hậu Viện Tu Tiên Giới* (2:3, 800×1200)
- `assets/cover-1026.jpg` — Bìa *Canh Ba Đừng Trả Lời Tin Nhắn Của Người Đã Khuất* (2:3, 800×1200)
- `assets/cover-2001.jpg` — Bìa Global EN *The Midnight Rules of Ward 13* (2:3, 800×1200)
- `assets/cover-2002.jpg` — Bìa Global EN *Sherlock Holmes: A Scandal in Bohemia* (2:3, 800×1200)
- `assets/cover-2006.jpg` — Bìa Global EN *Ashes of the Immortal Forge* (2:3, 800×1200)
- `assets/bg-rain.jpg`, `assets/bg-ink.jpg`, `assets/bg-cassette.jpg` — 3 cảnh nền hiện có.


---

## Tài liệu tương thích và prompt v6.1

# CHANGELOG · StoryCast v6.1 (Motion Comic + 3D Shader Director)

> **Tệp bàn giao duy nhất cho AI và GitHub.** Chỉ cần gửi tệp `CHANGELOG.md` này cho AI viết truyện hoặc AI lập trình để nắm trọn kiến trúc, hợp đồng JSON Đạo Diễn (`storycast.director.v1`), tích hợp Rive (`.riv`) và các bộ prompt chuẩn.

---

## 1. Bản đồ kiến trúc & Lịch sử phiên bản

| Phiên bản | Thay đổi chính | Trạng thái |
|---|---|---|
| **v6.1** | Thêm chế độ **Bộ Ảnh Truyện Motion Comic (`scene: "image"`)**: chọn 1 lần nhiều ảnh (01 → 16+), tự sắp xếp tự nhiên, lưu kèm tập trong IndexedDB offline, hỗ trợ gọi theo tên file (`"08.jpg"`) hoặc số thứ tự (`8`), tự rải đều khi dùng văn bản thường, tích hợp 4 kiểu chuyển cảnh theo cảm xúc (`dissolve`, `whip`, `flash`, `wipe`), 4 hướng máy (`in`, `out`, `left`, `right`), giật khung theo từ nhấn và phủ khí quyển thống nhất. Bổ sung Prompt D cho AI đạo diễn bộ ảnh. | Bản hiện hành |
| **v6.0** | Xóa 3 cảnh vẽ 2D sơ sài của v5. Nâng cấp **3 Engine WebGL GLSL 3D chạy thẳng trên GPU điện thoại** (`orb3d`, `wave3d`, `circuit`) với bộ lọc bao biên âm thanh **35ms attack / 120ms release**, cảm biến nghiêng Gyroscope, tách riêng **Cảnh (Scene)** và **Cảm xúc (Mood)**. Tích hợp **Đạo diễn JSON (#3)**, **Rive State Machine Runtime (#5)**, **Âm thanh môi trường Web Audio Auto-Ducking + Rung xúc giác Haptics (#4)**, và **Xuất MP4 siêu tốc WebCodecs (`Mediabunny`)** tự lùi về `MediaRecorder` khi offline. | Bản trước |
| **v5.0** | Thêm khung dọc 9:16 + ngang 16:9 và quay xuất video `MediaRecorder`. | Đã thay bằng v6 |
| **v4.0** | Thiết kế lại giao diện kính tối 3 màn hình (Đang nghe / Thư viện Chủ đề / Thêm tập), IndexedDB lưu offline, ưu tiên đường 0 đồng (Nạp Audio + Giọng Chrome). | Kế thừa trong v6 |
| **v2–v3** | Bản PWA đầu tiên hỗ trợ PiP Canvas, nhúng 3 ảnh nền (`bg-rain.jpg`, `bg-ink.jpg`, `bg-cassette.jpg`). | Kế thừa tài nguyên |

### Cấu trúc tệp triển khai (GitHub Pages / PWA)
```text
storycast-app/
|-- index.html          Ứng dụng hoàn chỉnh (WebGL 3D Shaders + Director JSON + Rive + WebCodecs MP4 + IndexedDB)
|-- sw.js               Service Worker v6 (Network-first cho HTML, Cache-first cho assets)
|-- manifest.json       Cấu hình PWA / WebAPK chuẩn toàn màn hình
|-- CHANGELOG.md        Hồ sơ kiến trúc, schema JSON và bộ Prompt Đạo Diễn cho AI
`-- assets/
    |-- bg-rain.jpg     Ảnh nền Mưa Đêm
    |-- bg-ink.jpg      Ảnh nền Thủy Mặc
    |-- bg-cassette.jpg Ảnh nền Cassette
    |-- icon-192.png    Biểu tượng app 192x192
    `-- icon-512.png    Biểu tượng app 512x512
```

**Lưu ý đóng gói APK Android:** Nếu đóng gói APK từ repo này, `MainActivity` phải mở thẳng toàn màn hình URL GitHub Pages (Trusted Web Activity / WebView toàn màn hình), **cấm** tạo màn hình trung gian hay giao diện nhập liệu Android gốc chen trước giao diện web.

---

## 2. Hợp đồng JSON Đạo Diễn (`storycast.director.v1`)

App nhận **văn bản truyện thường** hoặc **1 khối JSON** dán thẳng vào ô nội dung ở tab **Thêm tập**.

* **Không bắt buộc có `start`/`end`:** Nếu chỉ đưa văn bản + chỉ đạo cảnh mà chưa có mốc giây, StoryCast v6 tự chia thời lượng từng cảnh tỷ lệ theo trọng số ký tự trên tổng độ dài file audio (hoặc giọng Chrome). Nếu có `start`/`end` thật (tính bằng giây), app khóa chính xác theo từng giây.
* **Các giá trị hợp lệ:**
  * `ratio`: `"9:16"` (TikTok / Shorts) hoặc `"16:9"` (YouTube / Podcast).
  * `ambient`: `"off"` | `"rain"` (mưa đêm) | `"drone"` (âm trầm linh dị). Tự nhỏ lại khi có tiếng người kể (Auto-Ducking).
  * `scene`:
    * `"image"` — **Bộ Ảnh Truyện Motion Comic** (dùng nhiều ảnh nạp từ máy, chạy Ken Burns + chuyển cảnh theo ngữ khí + hạt khí quyển thống nhất). Các khóa tùy chọn đi kèm:
      * `image`: tên tệp (`"08.jpg"`), tên không đuôi (`"08"`), hoặc số thứ tự 1-based (`8`). Nếu bỏ trống, app tự xoay lần lượt qua bộ ảnh.
      * `pan`: hướng máy quay `"in"` | `"out"` | `"left"` | `"right"`.
      * `transition`: chuyển cảnh vào ảnh `"dissolve"` (mờ mềm) | `"whip"` (lia ngang nhanh) | `"flash"` (lóe sáng cao trào) | `"wipe"` (quét tia sáng). Nếu bỏ trống, app tự chọn theo `mood`.
    * `"orb3d"` — Khối cầu lỏng 3D Raymarching (WebGL) biến dạng theo sóng giọng & viền sáng Fresnel.
    * `"wave3d"` — Lưới sóng không gian 3D holographic uốn lượn theo tần số âm thanh.
    * `"circuit"` — Bảng vi mạch AI 3D phát xung năng lượng từ lõi chip theo từng từ đọc.
    * `"rive"` — Chạy hoạt ảnh vector tương tác từ file `.riv` người dùng nạp (#5), tự đẩy biên độ giọng vào State Machine.
    * `"rain"` | `"ink"` | `"cassette"` — 3 cảnh ảnh nền điện ảnh có sẵn kèm hạt chuyển động.
  * `mood`: `"calm"` (xanh lam dịu) | `"mystic"` (tím lam huyền bí) | `"ominous"` (đỏ sẫm rợn người) | `"climax"` (cam lửa — vàng cao trào) | `"cyber"` (ngọc lục bảo — cyan công nghệ).
  * `cameraZoom`: số từ `0.85` đến `1.45` (mặc định `1.0`).
  * `emphasisWord`: 1–3 từ khóa đắt nhất trong câu để app phóng to và tô phát sáng riêng.
  * `haptic`: `true` hoặc `false` (bật rung ngắn 35ms trên điện thoại tại cú hù / cao trào).
  * `riveInput` *(chỉ dùng khi `scene: "rive"`)*: mức cường độ gợi ý `0..100` hoặc tên trạng thái.
  * `riveTrigger` *(chỉ dùng khi `scene: "rive"`)*: tên Trigger trong file `.riv` cần kích hoạt lúc vào cảnh (ví dụ `"pulse"`, `"hit"`, `"blink"`).

### Ví dụ JSON hợp lệ tối thiểu
```json
{
  "schema": "storycast.director.v1",
  "title": "Chương 1 — Cổ Trạch Trạch U",
  "topic": "Linh dị",
  "ratio": "9:16",
  "ambient": "drone",
  "scenes": [
    {
      "text": "Cuối con dốc đổ xuống vùng đất trũng tên là Trạch U, có một tòa cổ trạch lưng tựa bãi tha ma.",
      "scene": "orb3d",
      "mood": "mystic",
      "cameraZoom": 1.0,
      "emphasisWord": "Trạch U",
      "haptic": false
    },
    {
      "text": "Hễ sang canh ba, gió lạnh từ những ngôi mộ hoang lại lùa qua khe cửa buốt tận sống lưng.",
      "scene": "circuit",
      "mood": "ominous",
      "cameraZoom": 1.18,
      "emphasisWord": "buốt tận sống lưng",
      "haptic": true
    }
  ]
}
```

---

## 3. Bộ 3 Prompt chuẩn hướng dẫn AI viết truyện & chèn kịch bản Video Đạo Diễn

### Prompt A — Kiểu Đạo Diễn #3 (Chỉ dùng 3D WebGL Shaders & Ảnh nền có sẵn — Dễ dùng nhất)
Copy nguyên khung này dán cho AI (Gemini / ChatGPT / Claude) kèm ý tưởng hoặc chương truyện của bạn:

```text
Bạn là tác giả kiêm đạo diễn hình ảnh cho ứng dụng StoryCast v6.
Nhiệm vụ: Từ chủ đề hoặc đoạn truyện tôi cung cấp, hãy viết/biên tập thành kịch bản nghe podcast cuốn hút và xuất ra DUY NHẤT 1 khối JSON UTF-8 hợp lệ theo schema "storycast.director.v1" (không giải thích, không thêm lời mở đầu).

QUY TẮC ĐẠO DIỄN (#3):
1. Chia truyện thành các phân cảnh ngắn 15–35 từ mỗi phần tử trong mảng "scenes" để nhịp hình đổi mượt, không bị đơ một cảnh quá lâu.
2. Chỉ dùng các giá trị "scene" hợp lệ:
   - "orb3d": dẫn truyện nội tâm, mở đầu, mô tả không gian bí ẩn.
   - "wave3d": đoạn kể trôi chảy, hồi tưởng, di chuyển, không gian rộng.
   - "circuit": đoạn phân tích quy tắc, suy luận, dị tượng kỳ quặc, cao trào giật gân.
   - "rain" | "ink" | "cassette": xen kẽ khi chuyển bối cảnh đời thực, cổ trang hoặc hồi ức.
3. Gán "mood" khớp cảm xúc từng câu: "calm" | "mystic" | "ominous" | "climax" | "cyber".
4. Chỉnh "cameraZoom" tăng dần (1.0 -> 1.15 -> 1.3) ở các câu dồn dập; đặt "haptic": true CHỈ ở 1–3 cú twist hoặc điểm giật mình đắt nhất (không lạm dụng).
5. Chọn đúng 1 cụm 1–3 chữ đắt giá nhất trong "text" điền vào "emphasisWord" (phải khớp chính xác chữ có trong "text").
6. Không tự bịa mốc thời gian "start"/"end" trừ khi tôi cung cấp file SRT/LRC thật.

ĐỊNH DẠNG ĐẦU RA BẮT BUỘC:
{
  "schema": "storycast.director.v1",
  "title": "Tên chương ngắn gọn",
  "topic": "Linh dị",
  "ratio": "9:16",
  "ambient": "drone",
  "scenes": [
    {
      "text": "Nội dung câu truyện tiếng Việt đầy đủ dấu",
      "scene": "orb3d",
      "mood": "mystic",
      "cameraZoom": 1.0,
      "emphasisWord": "từ khóa",
      "haptic": false
    }
  ]
}
```

---

### Prompt B — Kiểu Đạo Diễn #5 (Chuyên điều khiển hoạt ảnh Vector Rive `.riv`)
Dùng khi bạn đã nạp sẵn 1 tệp hoạt ảnh `.riv` (như `hud.riv`, `fire_fx.riv`, `atmosphere.riv`, nhân vật hoặc mắt biểu cảm) vào StoryCast v6:

```text
Bạn là đạo diễn hoạt ảnh tương tác Rive cho StoryCast v6.
Nhiệm vụ: Chuyển đoạn truyện tôi đưa thành DUY NHẤT 1 khối JSON "storycast.director.v1" tập trung điều khiển cảnh Rive ("scene": "rive").

THÔNG TIN TỆP RIVE CỦA TÔI (điền trước khi gửi):
- Tên tệp .riv: [ví dụ: hud.riv]
- Danh sách Trigger có sẵn (nếu biết): [ví dụ: pulse, alert, hit]

QUY TẮC ĐẠO DIỄN (#5):
1. Đặt "scene": "rive" cho các cảnh trung tâm.
2. Đặt "riveInput" (số 0 đến 100) để điều chỉnh mức độ hoạt động cơ bản của hoạt ảnh theo nhịp truyện (nhẹ nhàng: 20–35, căng thẳng: 60–80, cao trào: 95–100).
3. Chỉ điền "riveTrigger" tại đúng câu có biến cố bất ngờ; các câu thường để chuỗi rỗng "".
4. Luôn gán "mood" ("calm" | "mystic" | "ominous" | "climax" | "cyber") để màu chữ và ánh nền đổi đồng bộ cùng nhân vật Rive, và điền "emphasisWord" khớp chính xác chữ trong "text".
5. Trả duy nhất 1 khối JSON chuẩn, không giải thích ngoài lề.
```

---

### Prompt C — Đạo Diễn Tổng Hợp (#3 + #5 Kết Hợp Cả 2 — Chuẩn Sản Xuất Shorts/Reels Cao Cấp)
Kết hợp linh hoạt **3D WebGL Shaders** (dẫn bối cảnh + cao trào) và **Rive Vector State Machine** (nhân vật/biểu tượng tương tác ở các điểm nhấn):

```text
Bạn là tổng đạo diễn video kể chuyện cho StoryCast v6 (kết hợp WebGL 3D Shaders #3 và Rive Vector #5).
Hãy viết/biên tập đoạn truyện tôi cung cấp thành kịch bản hoàn chỉnh và trả về DUY NHẤT 1 khối JSON chuẩn "storycast.director.v1" (không markdown thừa, không giải thích).

CHIẾN LƯỢC PHỐI CẢNH (#3 + #5):
1. Mở đầu (Hook 3–5 giây đầu): Chọn "orb3d" hoặc "circuit" với "cameraZoom": 1.2, "mood": "ominous" hoặc "climax", chọn "emphasisWord" gây tò mò mạnh.
2. Dẫn chuyện & Xây không khí: Luân phiên "orb3d" (nội tâm), "wave3d" (diễn tiến), "ink"/"rain" (chuyển cảnh không gian) với "mood" biến thiên dần từ "calm"/"mystic" sang "ominous".
3. Cảnh điểm nhấn tương tác Rive (#5): Ở 2–3 đoạn đối thoại hoặc biến cố trung tâm, chuyển sang "scene": "rive", truyền "riveInput" (30–100) và "riveTrigger" (nếu khớp hành động mạnh) kèm "haptic": true.
4. Nhịp cắt: Mỗi phần tử trong "scenes" dài 12–30 từ. Không lặp cùng 1 "scene" quá 2 lần liên tiếp.
5. Nếu người dùng không gửi mốc giây thật, KHÔNG tự bịa "start"/"end" (app sẽ tự đồng bộ theo giọng đọc).

CẤU TRÚC JSON BẮT BUỘC:
{
  "schema": "storycast.director.v1",
  "title": "Tên tập",
  "topic": "Linh dị",
  "ratio": "9:16",
  "ambient": "rain",
  "scenes": [
    {
      "text": "Câu thoại / lời kể",
      "scene": "orb3d",
      "mood": "mystic",
      "cameraZoom": 1.05,
      "emphasisWord": "cụm nhấn",
      "haptic": false,
      "riveInput": 40,
      "riveTrigger": ""
    }
  ]
}
```


---

### Prompt D — Đạo Diễn Bộ Ảnh Truyện (Motion Comic — Dùng trực tiếp 16 ảnh hoặc N ảnh)
Dùng khi bạn đã có sẵn 1 bộ ảnh minh họa đánh số (`01.jpg` → `16.jpg`) và muốn AI chia kịch bản ghép đúng từng ảnh (có thể xen kẽ vài cảnh 3D `orb3d`/`circuit` ở câu dẫn hoặc cao trào):

```text
Bạn là đạo diễn Motion Comic cho ứng dụng StoryCast v6.1.
Nhiệm vụ: Từ chương truyện và danh sách ảnh minh họa tôi cung cấp (mặc định 16 ảnh từ "01.jpg" đến "16.jpg"), hãy chia kịch bản và xuất ra DUY NHẤT 1 khối JSON UTF-8 hợp lệ theo schema "storycast.director.v1" (không giải thích, không thêm lời mở đầu).

QUY TẮC ĐẠO DIỄN BỘ ẢNH (v6.1):
1. Chia nội dung truyện bám sát đúng số lượng và thứ tự ảnh ("01.jpg" đến "16.jpg"). Mỗi ảnh có thể kéo dài 1–2 phân cảnh liên tiếp (mỗi phân cảnh 15–35 từ).
2. Đặt "scene": "image" kèm "image": "01.jpg" (hoặc số thứ tự 1..16). Cho phép xen kẽ 1–2 cảnh "orb3d" hoặc "circuit" ở đoạn suy luận/quy tắc nếu cần đổi nhịp.
3. Khóa chuyển động mượt không lặp hướng: luân phiên "pan" giữa "in", "right", "out", "left".
4. Chọn "transition" khớp ngữ khí:
   - "dissolve": đoạn kể êm, mở đầu, hồi ức.
   - "whip": chuyển cảnh hành động nhanh, đổi góc nhìn.
   - "flash": biến cố bất ngờ, cú hù, tiết lộ sự thật.
   - "wipe": chuyển sang phân tích, quy tắc hoặc yếu tố kỳ lạ.
5. Gán "mood" ("calm" | "mystic" | "ominous" | "climax" | "cyber"), chỉnh "cameraZoom" (1.0–1.3), điền đúng 1 cụm 1–3 chữ đắt giá có trong "text" vào "emphasisWord", đặt "haptic": true ở 1–3 điểm cao trào nhất.
6. Không tự bịa "start"/"end" trừ khi tôi đưa kèm file SRT/LRC thật.

ĐỊNH DẠNG ĐẦU RA BẮT BUỘC:
{
  "schema": "storycast.director.v1",
  "title": "Tên chương truyện",
  "topic": "Linh dị",
  "ratio": "9:16",
  "ambient": "drone",
  "scenes": [
    {
      "text": "Nội dung câu truyện tiếng Việt đầy đủ dấu",
      "scene": "image",
      "image": "01.jpg",
      "pan": "in",
      "transition": "dissolve",
      "mood": "mystic",
      "cameraZoom": 1.05,
      "emphasisWord": "cụm nhấn",
      "haptic": false
    }
  ]
}
```
