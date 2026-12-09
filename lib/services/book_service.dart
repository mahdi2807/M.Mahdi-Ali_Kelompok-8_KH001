import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import '../models/book.dart';

class BookService {
  static const String nim = '20250801204';
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/posts';

  static const double fallbackLat = -6.2088;
  static const double fallbackLng = 106.8456;

  // Cadangan di memori jika berjalan di Web
  static List<Book> _memoryCache = [];

  Future<File?> _getLocalFile() async {
    if (kIsWeb) return null;
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/books.json');
  }

  Future<List<Book>> loadLocalBooks() async {
    try {
      if (kIsWeb) return List<Book>.from(_memoryCache);
      final file = await _getLocalFile();
      if (file == null || !await file.exists()) return [];
      final content = await file.readAsString();
      if (content.trim().isEmpty) return [];
      final List<dynamic> decoded = jsonDecode(content);
      return decoded.map((e) => Book.fromJson(Map<String, dynamic>.from(e))).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveLocalBooks(List<Book> books) async {
    try {
      if (kIsWeb) {
        _memoryCache = List<Book>.from(books);
        return;
      }
      final file = await _getLocalFile();
      if (file != null) {
        final encoded = jsonEncode(books.map((b) => b.toJson()).toList());
        await file.writeAsString(encoded);
      }
    } catch (_) {
      // Abaikan jika penyimpanan file lokal tidak tersedia di platform tertentu
    }
  }

  Future<List<Book>> fetchInitialBooksFromApi() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl?_limit=5'))
          .timeout(const Duration(seconds: 6));
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((item) => Book.fromJson(Map<String, dynamic>.from(item))).toList();
      }
    } catch (_) {}

    // Data fallback jika API/internet tidak dapat dijangkau
    return [
      Book(id: 1, title: 'Clean Code', author: 'Robert C. Martin', isRead: true, latitude: fallbackLat, longitude: fallbackLng),
      Book(id: 2, title: 'Flutter in Action', author: 'Eric Windmill', isRead: false, latitude: fallbackLat, longitude: fallbackLng),
      Book(id: 3, title: 'Design Patterns', author: 'Erich Gamma', isRead: false, latitude: fallbackLat, longitude: fallbackLng),
    ];
  }

  Future<List<Book>> initializeBooks() async {
    final local = await loadLocalBooks();
    if (local.isNotEmpty) {
      return local;
    }
    final initial = await fetchInitialBooksFromApi();
    await saveLocalBooks(initial);
    return initial;
  }

  Future<Book> addBook({
    required String rawTitle,
    required String author,
    required double latitude,
    required double longitude,
    required int nextId,
  }) async {
    final titleWithNim = rawTitle.contains(nim) ? rawTitle : '$rawTitle - $nim';

    final payload = {
      'title': titleWithNim,
      'author': author,
      'isRead': false,
      'latitude': latitude,
      'longitude': longitude,
      'userId': 1,
    };

    try {
      await http
          .post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode(payload),
      )
          .timeout(const Duration(seconds: 6));
    } catch (_) {
      // Tetap lanjut simpan secara lokal jika jaringan lambat/terblokir
    }

    return Book(
      id: nextId,
      title: titleWithNim,
      author: author,
      isRead: false,
      latitude: latitude,
      longitude: longitude,
    );
  }

  Future<void> deleteBookApi(int id) async {
    try {
      await http
          .delete(Uri.parse('$baseUrl/$id'))
          .timeout(const Duration(seconds: 6));
    } catch (_) {}
  }

  Future<(double, double)> getCurrentCoordinates() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return (fallbackLat, fallbackLng);
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return (fallbackLat, fallbackLng);
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 6),
        ),
      );
      return (position.latitude, position.longitude);
    } catch (_) {
      return (fallbackLat, fallbackLng);
    }
  }
}