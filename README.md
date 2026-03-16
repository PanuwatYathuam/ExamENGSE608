# TravelCheck (แอปเช็กลิสต์การเดินทาง)

**ชื่อโจทย์:** โจทย์ที่ 11: แอปเช็กลิสต์การเดินทาง

**ชื่อผู้จัดทำ:** ภาณุวัฒน์ ยาท้วม

**รหัสนักศึกษา:** 67543210043-5

## ภาพหน้าจอแอปพลิเคชัน (Screenshots)
<table>
  <tr>
    <td align="center"><b>หน้า Dashboard</b><br><br><img src="screenshots/image.png" width="200"></td>
    <td align="center"><b>หน้ารายการสิ่งของ</b><br><br><img src="screenshots/image-1.png" width="200"></td>
    <td align="center"><b>หน้าเพิ่มข้อมูล</b><br><br><img src="screenshots/image-2.png" width="200"></td>
    <td align="center"><b>แก้ไขข้อมูล</b><br><br><img src="screenshots/image-3.png" width="200"></td>
  </tr>
  <tr>
    <td align="center"><b>หน้ารายละเอียด</b><br><br><img src="screenshots/image-4.png" width="200"></td>
    <td align="center"><b>เลือกหมวดหมู่</b><br><br><img src="screenshots/image-5.png" width="200"></td>
    <td align="center"><b>สถานะสิ่งของ</b><br><br><img src="screenshots/image-6.png" width="200"></td>
    <td align="center"><b>ค้นหาสิ่งของ</b><br><br><img src="screenshots/image-7.png" width="200"></td>
  </tr>
</table>

## [cite_start]รายละเอียดฟังก์ชัน [cite: 57]
[cite_start]แอปพลิเคชันสำหรับจัดการเช็กลิสต์สิ่งของก่อนการเดินทาง [cite: 97] [cite_start]โดยมีการใช้ `Provider` ในการจัดการ State [cite: 70] [cite_start]และบันทึกข้อมูลลงเครื่องด้วย `SQLite` [cite: 71] มีฟังก์ชันการทำงานดังนี้:
* [cite_start]**Dashboard:** หน้าสรุปผล แสดงจำนวนสิ่งของทั้งหมด, จำนวนที่จัดแล้ว, และจำนวนที่ยังไม่จัด [cite: 79, 80, 81, 108]
* [cite_start]**CRUD Operations:** สามารถเพิ่ม, แสดงรายการ, แก้ไข, และลบรายการสิ่งของได้ [cite: 75, 105]
* [cite_start]**Search & Filter:** สามารถค้นหาสิ่งของจากชื่อ [cite: 76, 106] [cite_start]และสามารถกรองรายการตามหมวดหมู่หรือสถานะการจัดเตรียมได้ [cite: 77, 107]
* [cite_start]**Detail Screen:** แสดงรายละเอียดของสิ่งของแต่ละรายการอย่างครบถ้วน [cite: 78]
* [cite_start]**Validation & UI:** มีการป้องกันการกรอกข้อมูลฟอร์มไม่ครบถ้วน [cite: 86] [cite_start]และมีการแสดงข้อความแจ้งเตือน (SnackBar) เมื่อทำการเพิ่ม แก้ไข หรือลบข้อมูลสำเร็จ [cite: 85]
* [cite_start]**ฟีเจอร์เสริม (+คะแนน):** รองรับการปัดเพื่อลบรายการ (Dismissible) [cite: 90][cite_start], มี Dialog ยืนยันก่อนการลบ [cite: 93][cite_start], และใช้ Dropdown ในการเลือกหมวดหมู่ [cite: 92]

## [cite_start]โครงสร้างฐานข้อมูล (Database / ER แบบง่าย) [cite: 58]
[cite_start]ระบบใช้ Local Database (SQLite) ในการเก็บข้อมูล [cite: 23, 71] [cite_start]ประกอบด้วย 2 ตารางหลัก [cite: 30] ดังนี้:

**1. [cite_start]Table: `categories` (ตารางหมวดหมู่)** [cite: 33]
* `id` (INTEGER, Primary Key, Auto Increment)
* `name` (TEXT, Not Null) - ชื่อหมวดหมู่

**2. [cite_start]Table: `items` (ตารางข้อมูลสิ่งของ)** [cite: 32, 98]
* `id` (INTEGER, Primary Key, Auto Increment)
* [cite_start]`name` (TEXT, Not Null) - ชื่อสิ่งของ [cite: 99]
* [cite_start]`category` (TEXT, Not Null) - หมวดหมู่ [cite: 100]
* [cite_start]`quantity` (INTEGER, Not Null) - จำนวน [cite: 101]
* [cite_start]`isPacked` (INTEGER, Not Null) - สถานะการจัดเตรียม (0 = ยังไม่จัด, 1 = จัดแล้ว) [cite: 102]
* [cite_start]`note` (TEXT) - หมายเหตุ [cite: 103]

## [cite_start]Package ที่ใช้ [cite: 59]
* [cite_start]`provider`: สำหรับจัดการสถานะข้อมูล (State Management) [cite: 6, 70]
* [cite_start]`sqflite`: สำหรับจัดการฐานข้อมูล Local Database (SQLite) [cite: 7, 23]
* `path`: สำหรับจัดการที่อยู่ (Path) ของไฟล์ฐานข้อมูลในเครื่อง
* [cite_start]`flutter_launcher_icons`: สำหรับจัดการและเปลี่ยน Icon ของแอปพลิเคชัน [cite: 28]

## [cite_start]วิธีรันโปรเจกต์ [cite: 60, 67]
1. ตรวจสอบให้แน่ใจว่าติดตั้ง Flutter SDK และรัน Emulator หรือเชื่อมต่ออุปกรณ์มือถือเรียบร้อยแล้ว
2. เปิด Terminal และเข้าไปที่โฟลเดอร์ของโปรเจกต์
3. ดึง Package ที่จำเป็นทั้งหมดด้วยคำสั่ง:
   ```bash
   flutter pub get
4. สั่งรันแอปพลิเคชันด้วยคำสั่ง:
   ```bash
   flutter run

