import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/book.dart';
import 'add_book_page.dart';
import 'book_detail_page.dart';

class HomePage extends StatelessWidget {
  final List<Book> books;
  final bool isLoading;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final Future<void> Function(String title, String author, double lat, double lng) onAddBook;
  final Future<void> Function(Book book) onToggleRead;
  final Future<void> Function(int id) onDeleteBook;

  const HomePage({
    super.key,
    required this.books,
    required this.isLoading,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.onAddBook,
    required this.onToggleRead,
    required this.onDeleteBook,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text('${l10n.bookCatalog} - 20250801204'),
        actions: [
          Row(
            children: [
              Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode, size: 20),
              Switch(
                value: isDarkMode,
                onChanged: (_) => onToggleTheme(),
              ),
            ],
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : books.isEmpty
          ? Center(child: Text(l10n.bookCatalog))
          : Padding(
        padding: const EdgeInsets.all(10.0),
        child: GridView.builder(
          itemCount: books.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.78,
          ),
          itemBuilder: (context, index) {
            final book = books[index];
            return Card(
              elevation: 3,
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BookDetailPage(
                        book: book,
                        onToggleRead: () => onToggleRead(book),
                      ),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Chip(
                            label: Text(
                              book.isRead ? l10n.read : l10n.notRead,
                              style: const TextStyle(fontSize: 10),
                            ),
                            backgroundColor: book.isRead
                                ? Colors.indigo.withValues(alpha: 0.2)
                                : Colors.grey.withValues(alpha: 0.2),
                            padding: EdgeInsets.zero,
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red, size: 20),
                            tooltip: l10n.delete,
                            onPressed: () => onDeleteBook(book.id),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        book.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${l10n.author}:${book.author}',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12),
                      ),
                      const Spacer(),
                      Text(
                        'Lat: ${book.latitude.toStringAsFixed(2)}, Lng:${book.longitude.toStringAsFixed(2)}',
                        style: const TextStyle(fontSize: 10, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddBookPage(onSaveBook: onAddBook),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: Text(l10n.addBook),
      ),
    );
  }
}