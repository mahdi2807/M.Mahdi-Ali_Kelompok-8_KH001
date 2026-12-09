import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/book.dart';

class BookDetailPage extends StatefulWidget {
  final Book book;
  final Future<void> Function() onToggleRead;

  const BookDetailPage({
    super.key,
    required this.book,
    required this.onToggleRead,
  });

  @override
  State<BookDetailPage> createState() => _BookDetailPageState();
}

class _BookDetailPageState extends State<BookDetailPage> {
  late bool _isRead;

  @override
  void initState() {
    super.initState();
    _isRead = widget.book.isRead;
  }

  Future<void> _handleToggle() async {
    await widget.onToggleRead();
    setState(() {
      _isRead = !_isRead;
    });
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Status baca diperbarui!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.book.title} - 20250801204'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${l10n.title}:',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            Text(widget.book.title, style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 16),
            Text(
              '${l10n.author}:',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            Text(widget.book.author, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 16),
            Text(
              '${l10n.location}:',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            Text(
              'Latitude: ${widget.book.latitude}\nLongitude: ${widget.book.longitude}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            Text(
              '${l10n.readingStatus}:',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            Chip(
              label: Text(_isRead ? l10n.read : l10n.notRead),
              backgroundColor: _isRead ? Colors.indigo.shade100 : Colors.orange.shade100,
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _handleToggle,
                icon: Icon(_isRead ? Icons.undo : Icons.check_circle),
                label: Text(_isRead ? l10n.notRead : l10n.read),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}