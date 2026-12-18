Flutter Car Installment App (แอปคำนวณงวดรถ)โปรเจ็กต์แอปพลิเคชันคำนวณค่างวดรถยนต์ พัฒนาด้วย Flutter ออกแบบในรูปแบบหน้าจอมือถือ (Mobile Layout) โทนสีแดง
📸 ตัวอย่างหน้าจอแอป (Screenshots)
1. หน้า Splash Screen
   <img width="295" height="690" alt="png1" src="https://github.com/user-attachments/assets/27838a0a-f315-48dc-b8ff-2d41156f7f19" />

2. หน้ากรอกข้อมูลเริ่มต้น
  <img width="422" height="992" alt="png2" src="https://github.com/user-attachments/assets/2ea85098-b5fc-4ba7-aa9c-464b6aa89639" />

3. หน้าแจ้งเตือน (Validate)
 <img width="1518" height="996" alt="png3" src="https://github.com/user-attachments/assets/8ba65deb-d4d8-4d8d-95d3-8f809affbc0e" />

7. หน้าแสดงผลลัพธ์
  <img width="422" height="978" alt="png4" src="https://github.com/user-attachments/assets/e3694612-c409-4b92-9195-bd885cf1cb2a" />

    ✨ ฟีเจอร์หลักSplash Screen (SplashScreenUi): แสดงหน้าจอเริ่มต้นเป็นเวลา 3 วินาที แล้วเปลี่ยนไปหน้าคำนวณแบบย้อนกลับไม่ได้Car Input & Calculator (CarInputUi):กรอกราคารถ (บาท), เงินดาวน์ (%), เลือกระยะเวลาผ่อน (24, 36, 48, 60, 72, 84 เดือน) และดอกเบี้ย (% ต่อปี)ตรวจสอบข้อมูลก่อนคำนวณ (Validation) พร้อมแจ้งเตือนด้วย SnackBar สีแดงปุ่ม ยกเลิก สำหรับล้างข้อมูลและรีเซ็ตกลับเป็นค่าเริ่มต้นแสดงผลค่างวดรถต่อเดือนในกล่องสรุปด้านล่าง
   🧮 สูตรการคำนวณ$\text{เงินดาวน์} = \text{ราคารถ} \times \frac{\text{เงินดาวน์ (\%)}}{100}$$\text{ยอดจัด} = \text{ราคารถ} - \text{เงินดาวน์}$$\text{ดอกเบี้ยทั้งหมด} = \text{ยอดจัด} \times \left(\frac{\text{ดอกเบี้ย (\%)}}{100}\right) \times \left(\frac{\text{ระยะเวลาผ่อน (เดือน)}}{12}\right)$$\text{ค่างวดรถ (บาท/เดือน)} = \frac{\text{ยอดจัด} + \text{ดอกเบี้ยทั้งหมด}}{\text{ระยะเวลาผ่อน (เดือน)}}$
   📁 โครงสร้างโฟลเดอร์lib/
├── main.dart                     # จุดเริ่มต้นของแอป
└── views/
    ├── splash_screen_ui.dart     # หน้าจอเริ่มต้น (Splash Screen)
    └── car_input_ui.dart         # หน้าจอคำนวณค่างวดรถ<img width="295" height="690" alt="png1" src="https://github.com/user-attachments/assets/1f06a4fc-4cc9-42bd-8590-ca744b79c3e9" />

🚀 วิธีรันโปรเจ็กต์flutter pub get
flutter run
