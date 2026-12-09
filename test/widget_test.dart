import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ujian_praktikum/l10n/app_localizations.dart';
import 'package:ujian_praktikum/models/book.dart';
import 'package:ujian_praktikum/pages/home_page.dart';

void main() {
  // 1. Unit Test Model (Book.fromJson)
  test('Unit Test 1: Book.fromJson memetakan data JSON dan nilai default dengan benar', () {
    final sampleJson = {
      'id': 1,
      'title': 'Clean Code',
      'userId': 3,
    };

    final book = Book.fromJson(sampleJson);

    expect(book.id, 1);
    expect(book.title, 'Clean Code');
    expect(book.author, 'Penulis Demo 3');
    expect(book.isRead, false);
    expect(book.latitude, 0.0);
    expect(book.longitude, 0.0);
  });

  // 2. Unit Test Logika Status Baca
  test('Unit Test 2: Perubahan status isRead dan perhitungan jumlah buku sudah dibaca', () {
    final books = [
      Book(id: 1, title: 'Buku A', author: 'Penulis A', isRead: false),
      Book(id: 2, title: 'Buku B', author: 'Penulis B', isRead: false),
      Book(id: 3, title: 'Buku C', author: 'Penulis C', isRead: true),
    ];

    // Ubah status buku pertama dari false ke true
    books[0] = books[0].copyWith(isRead: true);

    final readCount = books.where((b) => b.isRead).length;

    expect(books[0].isRead, true);
    expect(readCount, 2);
  });

  // 3. Widget Test Antarmuka
  testWidgets('Widget Test 3: Menampilkan AppBar dengan NIM dan tombol tambah buku', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('id'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: HomePage(
          books: [
            Book(id: 1, title: 'Laskar Pelangi - 20250801204', author: 'Andrea Hirata'),
          ],
          isLoading: false,
          isDarkMode: false,
          onToggleTheme: () {},
          onAddBook: (_, __, ___, ____) async {},
          onToggleRead: (_) async {},
          onDeleteBook: (_) async {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Katalog Buku - 20250801204'), findsOneWidget);
    expect(find.text('Tambah Buku'), findsOneWidget);
  });
}