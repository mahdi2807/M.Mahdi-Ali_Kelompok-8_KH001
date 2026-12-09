// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get bookCatalog => 'Katalog Buku';

  @override
  String get addBook => 'Tambah Buku';

  @override
  String get delete => 'Hapus';

  @override
  String get title => 'Judul';

  @override
  String get author => 'Penulis';

  @override
  String get readingStatus => 'Status Baca';

  @override
  String get notRead => 'Belum Dibaca';

  @override
  String get read => 'Sudah Dibaca';

  @override
  String get location => 'Lokasi';

  @override
  String get darkMode => 'Mode Gelap';

  @override
  String get enterBookTitle => 'Masukkan judul buku';

  @override
  String get enterAuthorName => 'Masukkan nama penulis';
}
