import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../services/book_service.dart';

class AddBookPage extends StatefulWidget {
  final Future<void> Function(String title, String author, double lat, double lng) onSaveBook;

  const AddBookPage({super.key, required this.onSaveBook});

  @override
  State<AddBookPage> createState() => _AddBookPageState();
}

class _AddBookPageState extends State<AddBookPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _service = BookService();

  double _latitude = BookService.fallbackLat;
  double _longitude = BookService.fallbackLng;
  bool _isGettingLocation = false;
  bool _isSaving = false;

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    super.dispose();
  }

  Future<void> _fetchLocation() async {
    setState(() => _isGettingLocation = true);
    try {
      final (lat, lng) = await _service.getCurrentCoordinates();
      if (!mounted) return;
      setState(() {
        _latitude = lat;
        _longitude = lng;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Koordinat LBS diperbarui: Lat $_latitude, Lng $_longitude'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isGettingLocation = false);
      }
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);
    try {
      await widget.onSaveBook(
        _titleController.text.trim(),
        _authorController.text.trim(),
        _latitude,
        _longitude,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Buku berhasil ditambahkan!')),
      );
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menyimpan: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isEn = Localizations.localeOf(context).languageCode == 'en';

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.addBook),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: isEn ? 'Book Title' : 'Judul Buku',
                  hintText: 'Contoh: Laskar Pelangi',
                  border: const OutlineInputBorder(),
                ),
                validator: (val) =>
                val == null || val.trim().isEmpty ? 'Judul buku wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _authorController,
                decoration: InputDecoration(
                  labelText: isEn ? 'Author' : 'Penulis',
                  hintText: 'Contoh: Andrea Hirata',
                  border: const OutlineInputBorder(),
                ),
                validator: (val) =>
                val == null || val.trim().isEmpty ? 'Nama penulis wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.location_on, color: Colors.indigo),
                  title: Text(isEn ? 'Location Coordinates (LBS)' : 'Koordinat Lokasi (LBS)'),
                  subtitle: Text(
                    'Lat: ${_latitude.toStringAsFixed(4)}, Lng: ${_longitude.toStringAsFixed(4)}',
                  ),
                  trailing: _isGettingLocation
                      ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                      : ElevatedButton(
                    onPressed: _fetchLocation,
                    child: const Text('Ambil LBS'),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _isSaving ? null : _submit,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: _isSaving
                    ? const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(strokeWidth: 2.5),
                )
                    : Text(l10n.addBook),
              ),
            ],
          ),
        ),
      ),
    );
  }
}