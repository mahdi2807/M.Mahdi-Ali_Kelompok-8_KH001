// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get bookCatalog => 'Book Catalog';

  @override
  String get addBook => 'Add Book';

  @override
  String get delete => 'Delete';

  @override
  String get title => 'Title';

  @override
  String get author => 'Author';

  @override
  String get readingStatus => 'Reading Status';

  @override
  String get notRead => 'Not Read';

  @override
  String get read => 'Read';

  @override
  String get location => 'Location';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get enterBookTitle => 'Enter book title';

  @override
  String get enterAuthorName => 'Enter author name';
}
