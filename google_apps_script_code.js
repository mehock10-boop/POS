// Google Apps Script สำหรับรับข้อมูลลงทะเบียนจาก register-*.html
// วิธีใช้:
// 1) เปิด Google Sheet ใหม่
// 2) ไป Extensions > Apps Script
// 3) ลบโค้ดเดิม แล้ววางโค้ดนี้
// 4) กด Deploy > New deployment > Web app
// 5) Execute as: Me / Who has access: Anyone
// 6) Copy Web app URL ไปใส่ใน GOOGLE_SCRIPT_URL ของ register-jimmy.html, register-glam.html, register-ladda.html

function setupHeader_() {
  const sheet = SpreadsheetApp.getActiveSpreadsheet().getActiveSheet();
  if (sheet.getLastRow() === 0) {
    sheet.appendRow([
      'วันที่สมัคร', 'สาขา', 'ชื่อ', 'เบอร์โทร', 'อีเมล', 'วันเกิด', 'เพศ',
      'หมายเหตุ', 'โค้ดส่วนลด', 'ส่วนลด', 'ช่องทาง', 'ID'
    ]);
  }
}

function doPost(e) {
  try {
    setupHeader_();
    const sheet = SpreadsheetApp.getActiveSpreadsheet().getActiveSheet();
    const data = JSON.parse(e.postData.contents || '{}');

    sheet.appendRow([
      new Date(),
      data.branch || '',
      data.name || '',
      data.phone || '',
      data.email || '',
      data.dob || '',
      data.gender || '',
      data.note || '',
      data.welcome_voucher_code || '',
      data.welcome_discount_amount || 50,
      data.registration_channel || '',
      data.id || ''
    ]);

    return ContentService
      .createTextOutput(JSON.stringify({ success: true }))
      .setMimeType(ContentService.MimeType.JSON);
  } catch (err) {
    return ContentService
      .createTextOutput(JSON.stringify({ success: false, error: String(err) }))
      .setMimeType(ContentService.MimeType.JSON);
  }
}

function doGet() {
  setupHeader_();
  return ContentService
    .createTextOutput(JSON.stringify({ ok: true, message: 'Salon registration API is working' }))
    .setMimeType(ContentService.MimeType.JSON);
}
