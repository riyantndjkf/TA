import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/history_item.dart';
import 'classifier_service.dart';

class HistoryService {
  static final HistoryService instance = HistoryService._();
  HistoryService._();

  static const _key = 'catskin_history_v1';

  Future<List<HistoryItem>> getAll() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? const [];

    final items = raw
        .map(HistoryItem.fromJson)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return items;
  }

  Future<HistoryItem> save({
    required String sourceImagePath,
    required String label,
    required double confidence,
    required int inferenceMs,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final current = prefs.getStringList(_key) ?? <String>[];

    final dir = await getApplicationDocumentsDirectory();
    final historyDir = Directory('${dir.path}/history_images');
    if (!await historyDir.exists()) {
      await historyDir.create(recursive: true);
    }

    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final targetPath = '${historyDir.path}/scan_$timestamp.jpg';

    try {
      await File(sourceImagePath).copy(targetPath);
    } catch (_) {
      // Kalau copy gagal, tetap simpan path sumber.
    }

    final savedPath =
        await File(targetPath).exists() ? targetPath : sourceImagePath;

    final item = HistoryItem(
      id: '$timestamp',
      label: label,
      confidence: confidence,
      imagePath: savedPath,
      createdAt: DateTime.now(),
      inferenceMs: inferenceMs,
    );

    current.insert(0, item.toJson());

    // Starter: batasi 50 item agar penyimpanan sederhana tetap ringan.
    final trimmed = current.take(50).toList();

    await prefs.setStringList(_key, trimmed);
    return item;
  }

  Future<void> delete(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final current = prefs.getStringList(_key) ?? <String>[];

    HistoryItem? target;
    final kept = <String>[];

    for (final raw in current) {
      final item = HistoryItem.fromJson(raw);
      if (item.id == id) {
        target = item;
      } else {
        kept.add(raw);
      }
    }

    if (target != null) {
      final file = File(target.imagePath);
      if (await file.exists()) {
        try {
          await file.delete();
        } catch (_) {}
      }
    }

    await prefs.setStringList(_key, kept);
  }

  Future<void> clear() async {
    final items = await getAll();
    for (final item in items) {
      final file = File(item.imagePath);
      if (await file.exists()) {
        try {
          await file.delete();
        } catch (_) {}
      }
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
