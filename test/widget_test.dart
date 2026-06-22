import 'package:dnd_driver/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('opens quick login then driver dashboard', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Log In'), findsOneWidget);
    expect(find.text('Daftar di sini'), findsOneWidget);

    await tester.tap(find.text('Log In'));
    await tester.pumpAndSettle();

    expect(find.text('Masuk'), findsOneWidget);
    expect(find.text('Bantuan'), findsOneWidget);
    expect(find.text('Selamat Datang, FEBRIAN AHMAD FATONI'), findsOneWidget);
    expect(find.text('Login Cepat'), findsOneWidget);
    expect(find.text('Log in dengan Metode Lain'), findsOneWidget);
    expect(find.text('Log in dengan Akun Lain'), findsOneWidget);
    expect(find.text('Daftar'), findsOneWidget);

    await tester.ensureVisible(find.text('Log in dengan Metode Lain'));
    await tester.tap(find.text('Log in dengan Metode Lain'));
    await tester.pumpAndSettle();

    expect(find.text('Log in dengan Biometrik'), findsOneWidget);
    expect(find.text('Masuk dengan Password'), findsOneWidget);
    expect(find.text('Log in dengan No. Handphone'), findsOneWidget);
    expect(find.text('Batalkan'), findsOneWidget);

    await tester.ensureVisible(find.text('Batalkan'));
    await tester.tap(find.text('Batalkan'));
    await tester.pumpAndSettle();

    await tester.pumpWidget(
      const MaterialApp(
        home: DriverDashboardPage(
          user: DriverUser(
            name: 'FEBRIAN AHMAD FATONI',
            email: 'febrian@gmail.com',
            role: 'driver',
          ),
        ),
      ),
    );

    expect(find.text('FEBRIAN AH...'), findsOneWidget);
    expect(find.text('Daftar Pesanan'), findsOneWidget);
    expect(find.text('Status kerja tidak aktif'), findsWidgets);
    expect(find.text('Mulai Bekerja'), findsOneWidget);

    await tester.tap(find.text('5.00'));
    await tester.pumpAndSettle();

    expect(find.text('Insentif'), findsOneWidget);
    expect(find.text('Hari Ini'), findsOneWidget);
    expect(find.text('Penghasilan Hari Ini 1'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();

    await tester.tap(find.text('FEBRIAN AH...'));
    await tester.pumpAndSettle();

    expect(find.text('FEBRIAN AHMAD FATONI'), findsOneWidget);
    expect(find.text('Status Kerja'), findsOneWidget);
    expect(find.text('Pesanan Searah'), findsOneWidget);
    expect(find.text('Notifikasi'), findsOneWidget);
    expect(find.text('Saldo Saya'), findsOneWidget);
    expect(find.text('Pengaturan'), findsOneWidget);
  });
}
