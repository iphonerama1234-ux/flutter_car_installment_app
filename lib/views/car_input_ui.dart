import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CarInputUi extends StatefulWidget {
  const CarInputUi({super.key});

  @override
  State<CarInputUi> createState() => _CarInputUiState();
}

class _CarInputUiState extends State<CarInputUi> {
  // ตัวควบคุม TextField
  final TextEditingController _carPriceCtrl = TextEditingController();
  final TextEditingController _downPaymentCtrl = TextEditingController();
  final TextEditingController _interestRateCtrl = TextEditingController();

  // รายการระยะเวลาผ่อน (เดือน)
  final List<int> _monthOptions = [24, 36, 48, 60, 72, 84];
  int _selectedMonth = 24;

  // เก็บผลลัพธ์ค่างวดต่อเดือน (null = ยังไม่แสดงผล)
  double? _monthlyInstallment;

  // แสดงแจ้งเตือน Snackbar สีแดงด้านล่าง
  void _showWarningSnackBar(String message) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFFE54B35),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // ฟังก์ชันคำนวณค่างวดรถ
  void _calculateInstallment() {
    // ซ่อนคีย์บอร์ด
    FocusScope.of(context).unfocus();

    // 1. ตรวจสอบการกรอกข้อมูล (Validate input)
    if (_carPriceCtrl.text.trim().isEmpty) {
      _showWarningSnackBar('กรุณาป้อนราคารถ');
      return;
    }
    if (_downPaymentCtrl.text.trim().isEmpty) {
      _showWarningSnackBar('กรุณาป้อนจำนวนเงินดาวน์ (%)');
      return;
    }
    if (_interestRateCtrl.text.trim().isEmpty) {
      _showWarningSnackBar('กรุณาป้อนดอกเบี้ย (ร้อยละต่อปี)');
      return;
    }

    // แปลงค่าเป็นตัวเลข
    final double? carPrice = double.tryParse(_carPriceCtrl.text.trim());
    final double? downPaymentPercent = double.tryParse(_downPaymentCtrl.text.trim());
    final double? interestRate = double.tryParse(_interestRateCtrl.text.trim());

    if (carPrice == null || carPrice <= 0) {
      _showWarningSnackBar('กรุณาป้อนราคารถให้ถูกต้อง');
      return;
    }
    if (downPaymentPercent == null || downPaymentPercent < 0 || downPaymentPercent >= 100) {
      _showWarningSnackBar('กรุณาป้อนเงินดาวน์ระหว่าง 0 - 99%');
      return;
    }
    if (interestRate == null || interestRate < 0) {
      _showWarningSnackBar('กรุณาป้อนดอกเบี้ยให้ถูกต้อง');
      return;
    }

    // 2. คำนวณตามสูตรที่กำหนด
    // เงินดาวน์ = ราคารถ * เงินดาวน์ (%) / 100
    double downPaymentAmount = carPrice * downPaymentPercent / 100;
    // ยอดจัด = ราคารถ - เงินดาวน์
    double financeAmount = carPrice - downPaymentAmount;
    // ดอกเบี้ยทั้งหมด = ยอดจัด * (ดอกเบี้ย (ร้อยละต่อปี) / 100) * (ระยะเวลาผ่อน (เดือน) / 12)
    double totalInterest = financeAmount * (interestRate / 100) * (_selectedMonth / 12);
    // ค่างวดรถ = (ยอดจัด + ดอกเบี้ยทั้งหมด) / ระยะเวลาผ่อน (เดือน)
    double installment = (financeAmount + totalInterest) / _selectedMonth;

    setState(() {
      _monthlyInstallment = installment;
    });
  }

  // ฟังก์ชันล้างข้อมูลให้กลับไปเหมือนตอนเริ่มต้น
  void _resetForm() {
    FocusScope.of(context).unfocus();
    setState(() {
      _carPriceCtrl.clear();
      _downPaymentCtrl.clear();
      _interestRateCtrl.clear();
      _selectedMonth = 24;
      _monthlyInstallment = null;
    });
  }

  @override
  void dispose() {
    _carPriceCtrl.dispose();
    _downPaymentCtrl.dispose();
    _interestRateCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E5E5), // พื้นหลังด้านนอกเวลารันบนเว็บ
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420), // บังคับขนาดให้เหมือนหน้าจอมือถือ
          child: Scaffold(
            backgroundColor: const Color(0xFFFFF5F5), // พื้นหลังในแอปโทนแดงอ่อน
            appBar: AppBar(
              backgroundColor: const Color(0xFF8B0000), // แถบด้านบนสีแดงเข้ม
              centerTitle: true,
              title: const Text(
                'คำนวณงวดรถ',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // หัวข้อและไอคอนด้านบน
                    const Center(
                      child: Text(
                        'คำนวณงวดรถ',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF8B0000),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.red.withOpacity(0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.directions_car_filled_rounded,
                          size: 56,
                          color: Color(0xFFC62828),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // ราคารถ (บาท)
                    const Text(
                      'ราคารถ (บาท)',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF7F1D1D),
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _carPriceCtrl,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                      ],
                      decoration: InputDecoration(
                        hintText: 'เช่น 1,299,990.00  879,000.00',
                        hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: const BorderSide(color: Color(0xFFDC2626)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: const BorderSide(color: Colors.black26),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: const BorderSide(color: Color(0xFFC62828), width: 1.5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // จำนวนเงินดาวน์ (%)
                    const Text(
                      'จำนวนเงินดาวน์ (%)',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF7F1D1D),
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _downPaymentCtrl,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                      ],
                      decoration: InputDecoration(
                        hintText: 'เช่น 15, 20',
                        hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: const BorderSide(color: Color(0xFFDC2626)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: const BorderSide(color: Colors.black26),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: const BorderSide(color: Color(0xFFC62828), width: 1.5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // ระยะเวลาผ่อน (เดือน)
                    const Text(
                      'ระยะเวลาผ่อน (เดือน)',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF7F1D1D),
                      ),
                    ),
                    const SizedBox(height: 8),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final buttonWidth = (constraints.maxWidth - 24) / 3;
                        return Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: _monthOptions.map((month) {
                            final bool isSelected = _selectedMonth == month;
                            return SizedBox(
                              width: buttonWidth,
                              height: 40,
                              child: OutlinedButton(
                                onPressed: () {
                                  setState(() {
                                    _selectedMonth = month;
                                  });
                                },
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: isSelected ? const Color(0xFFC62828) : Colors.white,
                                  foregroundColor: isSelected ? Colors.white : const Color(0xFF7F1D1D),
                                  side: BorderSide(
                                    color: isSelected ? const Color(0xFFC62828) : Colors.black26,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                                child: Text(
                                  '$month',
                                  style: const TextStyle(fontWeight: FontWeight.w600),
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      },
                    ),
                    const SizedBox(height: 16),

                    // ดอกเบี้ย (ร้อยละต่อปี)
                    const Text(
                      'ดอกเบี้ย (ร้อยละต่อปี)',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF7F1D1D),
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _interestRateCtrl,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                      ],
                      decoration: InputDecoration(
                        hintText: 'เช่น 1.99, 2.99',
                        hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: const BorderSide(color: Color(0xFFDC2626)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: const BorderSide(color: Colors.black26),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: const BorderSide(color: Color(0xFFC62828), width: 1.5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // ปุ่มคำนวณ
                    ElevatedButton(
                      onPressed: _calculateInstallment,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF8B0000),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      child: const Text(
                        'คำนวณ',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // ปุ่มยกเลิก (ล้างข้อมูล)
                    ElevatedButton(
                      onPressed: _resetForm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4B5563), // สีเทาเข้มตัดกับปุ่มแดง
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      child: const Text(
                        'ยกเลิก',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),

                    // ส่วนแสดงผลลัพธ์ (จะแสดงเฉพาะตอนกดคำนวณแล้วเท่านั้น)
                    if (_monthlyInstallment != null) ...[
                      const SizedBox(height: 28),
                      const Center(
                        child: Text(
                          'ผลค่างวดรถ',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF8B0000),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF8B0000),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            const Text(
                              'ค่างวดรถ',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white70,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _monthlyInstallment!.toStringAsFixed(2),
                              style: const TextStyle(
                                fontSize: 34,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'บาท/เดือน',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}