import 'package:flutter/material.dart';
import 'l10n/app_localizations.dart';
import 'models/book.dart';
import 'pages/home_page.dart';
import 'pages/splash_page.dart';
import 'pages/summary_settings_page.dart';
import 'services/book_service.dart';

void main() {
  runApp(const BookCatalogApp());
}

class BookCatalogApp extends StatefulWidget {
  const BookCatalogApp({super.key});

  @override
  State<BookCatalogApp> createState() => _BookCatalogAppState();
}

class _BookCatalogAppState extends State<BookCatalogApp> {
  final BookService _service = BookService();
  List<Book> _books = [];
  bool _isLoading = true;
  bool _isDarkMode = false;
  bool _enteredApp = false;
  int _navIndex = 0;

  Locale _locale = const Locale('id');

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    try {
      final items = await _service.initializeBooks();
      if (!mounted) return;
      setState(() {
        _books = items;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
    }
  }

  Future<void> _handleAddBook(String title, String author, double lat, double lng) async {
    final nextId = _books.isEmpty ? 1 : (_books.map((b) => b.id).reduce((a, b) => a > b ? a : b) + 1);
    final newBook = await _service.addBook(
      rawTitle: title,
      author: author,
      latitude: lat,
      longitude: lng,
      nextId: nextId,
    );
    final updated = [..._books, newBook];
    await _service.saveLocalBooks(updated);
    setState(() => _books = updated);
  }

  Future<void> _handleToggleRead(Book target) async {
    final updated = _books.map((b) {
      if (b.id == target.id) {
        return b.copyWith(isRead: !b.isRead);
      }
      return b;
    }).toList();
    await _service.saveLocalBooks(updated);
    setState(() => _books = updated);
  }

  Future<void> _handleDeleteBook(int id) async {
    await _service.deleteBookApi(id);
    final updated = _books.where((b) => b.id != id).toList();
    await _service.saveLocalBooks(updated);
    if (!mounted) return;
    setState(() => _books = updated);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Buku dihapus!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Katalog Buku - 20250801204',
      locale: _locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: !_enteredApp
          ? SplashPage(onEnter: () => setState(() => _enteredApp = true))
          : Scaffold(
        body: _navIndex == 0
            ? HomePage(
          books: _books,
          isLoading: _isLoading,
          isDarkMode: _isDarkMode,
          onToggleTheme: () => setState(() => _isDarkMode = !_isDarkMode),
          onAddBook: _handleAddBook,
          onToggleRead: _handleToggleRead,
          onDeleteBook: _handleDeleteBook,
        )
            : SummarySettingsPage(
          books: _books,
          currentLocale: _locale,
          onChangeLocale: (loc) => setState(() => _locale = loc),
          isDarkMode: _isDarkMode,
          onToggleTheme: () => setState(() => _isDarkMode = !_isDarkMode),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _navIndex,
          onDestinationSelected: (idx) => setState(() => _navIndex = idx),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.book), label: 'Katalog'),
            NavigationDestination(icon: Icon(Icons.bar_chart), label: 'Ringkasan'),
          ],
        ),
      ),
    );
  }
}