# Quiz Q1 + Q2 · ส่วนปฏิบัติ · คำตอบ

ชื่อ-สกุล:
รหัสนักศึกษา: 67124875
ค่าของฉัน (จาก lib/config.dart): minTitle = 5 · maxPages = 500

ทุกข้อต้องอ้างโค้ดของตัวเองเป็น `ไฟล์:บรรทัด` และใช้ภาพจากแอปของตัวเอง
คำตอบที่ไม่ตรงกับโค้ดที่ส่ง ข้อนั้นได้ 0

## A1 · validation (Q1)
- `validateTitle` อยู่ที่ `lib/validators.dart:5-11`:
  ```dart
  String? validateTitle(String? v) {
    final title = v?.trim() ?? '';
    if (title.length < minTitle) {
      return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
    }
    return null;
  }
  ```
- เมื่อ `minTitle = 5`, input ที่ถูกปฏิเสธคือ `"Read"` (หลัง trim ยาว 4 ตัวอักษร) และ error คือ `ชื่อต้องยาวอย่างน้อย 5 ตัวอักษร` → screenshots/s2_error.png
- input ที่ผ่านพอดีขอบคือ `" Books "` (หลัง trim เหลือ `"Books"` ยาว 5 ตัวอักษร)
- `.trim()` ตัดช่องว่างหัวท้ายก่อนตรวจความยาว จึงนับเฉพาะตัวอักษรของชื่อหนังสือ

## A2 · setState (Q1)
- บรรทัดที่เรียก `setState` หลังกลับจากปุ่ม "อ่านจบแล้ว" คือ `lib/screens/home_screen.dart:38-40`
- ถ้าเปลี่ยนเป็น `book.finished = true` โดยไม่เรียก `setState`, Flutter จะไม่ได้รับคำสั่งให้ rebuild หน้าจอ จึงไม่รับประกันว่าแถวและตัวนับจะแสดงสถานะใหม่ทันที; `setState` ทำให้ Home วาด UI จากสถานะล่าสุด
- (ใส่ setState กลับคืนก่อนส่ง)

## A3 · รับผลลัพธ์จาก Add (Q2)
- Home รอผลจาก Add ที่ `lib/screens/home_screen.dart:19-22`:
  ```dart
  final book = await Navigator.of(
    context,
  ).push<Book>(MaterialPageRoute(builder: (_) => const AddScreen()));
  ```
- ถ้ากด Back จะได้ `null`; `lib/screens/home_screen.dart:24` ตรวจ `if (book == null) return;` จึงไม่เพิ่มรายการ
- ตรวจ `mounted` ที่ `lib/screens/home_screen.dart:23` เพราะระหว่าง `await` หน้า Home อาจถูก dispose แล้ว; ห้ามเรียก `setState` บน State ที่ถูก dispose

## A4 · ข้อมูลระหว่างหน้า (Q2)
- Home ส่ง `Book` ของแถวนั้นเข้า constructor `DetailScreen(book: book)` ผ่าน `Navigator.push` ที่ `lib/screens/home_screen.dart:31-35`; constructor รับค่าไว้ที่ `lib/screens/detail_screen.dart:7-9`
- เมื่อกด "อ่านจบแล้ว" Detail ส่ง `true` กลับด้วย `Navigator.pop(true)` ที่ `lib/screens/detail_screen.dart:25-26`
- list อยู่ใน `_HomeScreenState` ที่ `lib/screens/home_screen.dart:17` เพื่อให้ Home เป็นเจ้าของรายการเพียงที่เดียว; AddScreen มีหน้าที่รับข้อมูลแล้วส่ง `Book` กลับ ไม่สร้าง list ซ้ำ
- controller ทั้งสองตัวถูก dispose ที่ `lib/screens/add_screen.dart:20-23`

## การใช้ AI และแหล่งข้อมูล (ต้องกรอก ไม่หักคะแนนที่ใช้)
- ใช้ Copilot AI ใน VS Code ช่วยวิเคราะห์ starter และช่วยทำ validation กับการส่งข้อมูลระหว่าง Home, AddScreen และ DetailScreen รวมถึงช่วยจัดทำ tests
- ตรวจโค้ดและเลขบรรทัดกับไฟล์ในโปรเจกต์ แล้วรัน `flutter test`; ผลทดสอบผ่านทั้งหมด
