แก้เป็น Google Sheets แล้ว

ไฟล์ที่แก้แล้ว:
- register-jimmy.html
- register-glam.html
- register-ladda.html

สิ่งที่ต้องทำต่อ:
1. สร้าง Google Sheet ใหม่
2. เปิด Extensions > Apps Script
3. วางโค้ดจาก google_apps_script_code.js
4. Deploy > New deployment > Web app
5. ตั้ง Execute as: Me และ Who has access: Anyone
6. Copy Web app URL
7. เปิดไฟล์ register-jimmy.html / register-glam.html / register-ladda.html
8. แทนที่ PASTE_GOOGLE_SCRIPT_WEB_APP_URL_HERE ด้วย URL ที่ copy มา
9. Save แล้วลากโฟลเดอร์นี้ขึ้น Netlify
