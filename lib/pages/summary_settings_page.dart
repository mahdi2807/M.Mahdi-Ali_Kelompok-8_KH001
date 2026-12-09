import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/book.dart';

class SummarySettingsPage extends StatelessWidget {
  final List<Book> books;
  final Locale currentLocale;
  final ValueChanged<Locale> onChangeLocale;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const SummarySettingsPage({
    super.key,
    required this.books,
    required this.currentLocale,
    required this.onChangeLocale,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final readCount = books.where((b) => b.isRead).length;
    final notReadCount = books.length - readCount;

    return Scaffold(
      appBar: AppBar(
        title: Text('${l10n.readingStatus} - 20250801204'),
        actions: [
          Switch(
            value: isDarkMode,
            onChanged: (_) => onToggleTheme(),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Card(
            child: ListTile(
              leading: CircleAvatar(child: Icon(Icons.person)),
              title: Text('Muhammad Mahdi Ali'),
              subtitle: Text('NIM: 20250801204 (Genap) | Paket 1'),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Card(
                  color: Colors.indigo.withValues(alpha: 0.12),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Text('$readCount', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                        Text(l10n.read),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Card(
                  color: Colors.blue.withValues(alpha: 0.12),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Text('$notReadCount', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                        Text(l10n.notRead),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ListTile(
            title: const Text('Bahasa / Language'),
            trailing: SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'id', label: Text('ID')),
                ButtonSegment(value: 'en', label: Text('EN')),
              ],
              selected: {currentLocale.languageCode},
              onSelectionChanged: (selected) {
                onChangeLocale(Locale(selected.first));
              },
            ),
          ),
          SwitchListTile(
            title: Text(l10n.darkMode),
            value: isDarkMode,
            onChanged: (_) => onToggleTheme(),
          ),
        ],
      ),
    );
  }
}