# Lab 06: Form Handling and Inputs

โปรเจกต์ Flutter สำหรับพัฒนา **ฟอร์มลงทะเบียนเข้าร่วมกิจกรรมนิสิต (Student Activity Registration Form)** ตามแบบฝึกปฏิบัติบทที่ 6

## รายงานฉบับ PDF

> กดเปิดดูไฟล์รายงานผลการปฏิบัติงานฉบับเต็มได้ที่นี่: **[Lab06_Report.pdf](./Lab06_Report.pdf)**

*(หมายเหตุ: GitHub ไม่รองรับการฝัง PDF แบบ inline ใน README โดยตรง จึงแสดงภาพผลการรันทั้งหมดไว้ด้านล่างนี้ควบคู่กับลิงก์เปิดไฟล์ PDF)*

## ฟีเจอร์ที่พัฒนา

- โครงสร้างฟอร์มด้วย `Form`, `GlobalKey<FormState>` และ `SingleChildScrollView`
- ใช้ `TextEditingController` ครบ 5 ฟิลด์ พร้อมคืนทรัพยากรใน `dispose()`
- ข้อมูลพื้นฐาน (`TextFormField`) และ Validation:
  - ชื่อกิจกรรม (ห้ามเว้นว่าง)
  - รายละเอียดกิจกรรม (ห้ามเว้นว่าง และยาวอย่างน้อย 10 ตัวอักษร)
  - สถานที่จัดกิจกรรม (ห้ามเว้นว่าง)
  - อีเมล์ผู้สมัคร (ห้ามเว้นว่าง และตรวจรูปแบบอีเมลด้วย `RegExp`)
- Selection Widgets:
  - ประเภทกิจกรรม: `DropdownButtonFormField` (บังคับเลือก)
  - รูปแบบการเข้าร่วม (`Onsite` / `Online`): `RadioGroup` + `RadioListTile`
  - ทักษะที่ได้รับ: `CheckboxListTile` (`ทักษะผู้นำ`, `ทักษะจิตอาสา`, `ทักษะดิจิทัล`)
  - สถานะกิจกรรมเร่งด่วน: `SwitchListTile`
- วันที่จัดกิจกรรม: `showDatePicker()` แบบ `readOnly: true` ห้ามเลือกวันที่ย้อนหลัง
- ปุ่มคำสั่ง:
  - **บันทึกข้อมูล**: ตรวจสอบด้วย `validate()`, แสดง `SnackBar` และพิมพ์ข้อมูลออก Console ด้วย `debugPrint()`
  - **ล้างข้อมูล**: เรียก `reset()`, ล้าง Controller ทั้งหมด และคืนค่าตัวเลือกกลับเป็นค่าเริ่มต้น

## วิธีรันโปรเจกต์

```bash
flutter pub get
flutter run
```

## ภาพผลการรัน

### 1. หน้าจอเริ่มต้นของฟอร์ม
<img src="screenshots/01_initial_form.png" width="260" alt="หน้าจอเริ่มต้นของฟอร์ม">

### 2. การตรวจสอบความถูกต้องของข้อมูล (Validation)
<p>
  <img src="screenshots/02_validation_top.png" width="260" alt="ผลการตรวจสอบ Validation ส่วนบน">
  <img src="screenshots/02_validation_bottom.png" width="260" alt="ผลการตรวจสอบ Validation ส่วนล่าง">
</p>

### 3. การใช้งาน Selection Widgets
<img src="screenshots/03_selection_widgets.png" width="260" alt="การใช้งาน Selection Widgets">

### 4. การเลือกวันที่จัดกิจกรรม (`showDatePicker`)
<img src="screenshots/04_date_picker.png" width="260" alt="หน้าต่างเลือกวันที่จัดกิจกรรม">

### 5. การกรอกข้อมูลครบถ้วนและการบันทึกข้อมูลสำเร็จ
<p>
  <img src="screenshots/05_filled_form.png" width="260" alt="ข้อมูลที่กรอกครบถ้วนก่อนบันทึก">
  <img src="screenshots/05_submitted.png" width="260" alt="สถานะหลังกดบันทึกข้อมูลสำเร็จ">
</p>

ตัวอย่างผลลัพธ์บน Console (`debugPrint`):

```text
ชื่อกิจกรรม: อบรมพัฒนาแอปด้วย Flutter
รายละเอียดกิจกรรม: เรียนรู้การสร้างฟอร์มและตรวจสอบข้อมูลเบื้องต้น
สถานที่จัดกิจกรรม: ห้องปฏิบัติการคอมพิวเตอร์ 1
อีเมล์ผู้สมัคร: student01@tsu.ac.th
ประเภทกิจกรรม: กิจกรรมบังคับ
รูปแบบการเข้าร่วม: Online
ทักษะที่ได้รับ: [Leadership, Digital Literacy]
กิจกรรมเร่งด่วน: true
วันที่จัดกิจกรรม: 29/12/2026
```

### 6. การล้างข้อมูล (`Reset`)
<img src="screenshots/06_reset_form.png" width="260" alt="หน้าจอหลังกดปุ่มล้างข้อมูล">
