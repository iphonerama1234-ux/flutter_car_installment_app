import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_car_installment_app/main.dart';

void main() {
  testWidgets('App loads SplashScreenUi smoke test', (WidgetTester tester) async {
    // โหลดแอปหลักของคุณ
    await tester.pumpWidget(const FlutterCarInstallmentApp());

    // ตรวจสอบว่าแสดงข้อความหน้า Splash Screen ถูกต้อง
    expect(find.text('คำนวณงวดรถ'), findsOneWidget);
  });
}