import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../data/disease_data.dart';
import '../services/classifier_service.dart';
import '../services/history_service.dart';
import '../theme/app_theme.dart';
import 'camera_screen.dart';
import 'error_screen.dart';
import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _picker = ImagePicker();

  bool _modelReady = false;
  bool _busy = false;
  String? _modelError;

  @override
  void initState() {
    super.initState();
    _loadModel();
  }

  Future<void> _loadModel() async {
    try {
      await ClassifierService.instance.load();
      if (!mounted) return;
      setState(() => _modelReady = true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _modelError = '$e');
    }
  }

  Future<void> _fromGallery() async {
    final file = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 100,
    );
    if (file != null) {
      await _analyse(file.path);
    }
  }

  Future<void> _fromCamera() async {
    final path = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => const CameraScreen()),
    );

    if (path != null) {
      await _analyse(path);
    }
  }

  Future<void> _analyse(String path) async {
    if (_busy) return;

    setState(() => _busy = true);

    try {
      final bytes = await File(path).readAsBytes();
      final result = await ClassifierService.instance.classify(bytes);

      final saved = await HistoryService.instance.save(
        sourceImagePath: path,
        label: result.label,
        confidence: result.confidence,
        inferenceMs: result.inferenceMs,
      );

      if (!mounted) return;

      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            result: result,
            imagePath: saved.imagePath,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ErrorScreen(
            message: 'Gambar tidak dapat dianalisis.\n\n$e',
            onRetry: () => Navigator.of(context).pop(),
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Halo! 👋',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 3),
                        const Text(
                          'Yuk periksa kondisi kulit\nkucing kesayanganmu',
                          style: TextStyle(
                            color: AppColors.textMuted,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.settings_outlined),
                ],
              ),
              const SizedBox(height: 18),

              // Hero visual: mudah diganti menjadi asset foto kucing jika diinginkan.
              Container(
                height: 210,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFFFE2CF),
                      Color(0xFFFFF7F1),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(26),
                ),
                child: Stack(
                  children: [
                    const Positioned(
                      left: 22,
                      bottom: 20,
                      child: Icon(
                        Icons.pets,
                        size: 108,
                        color: Color(0xFFB85F3D),
                      ),
                    ),
                    Positioned(
                      right: 18,
                      top: 16,
                      child: Icon(
                        Icons.pets,
                        size: 28,
                        color: AppColors.secondary.withValues(alpha: .8),
                      ),
                    ),
                    const Positioned(
                      right: 18,
                      bottom: 18,
                      child: SizedBox(
                        width: 150,
                        child: Text(
                          'Periksa area kulit yang terlihat jelas dan gunakan pencahayaan yang cukup.',
                          style: TextStyle(
                            color: AppColors.primaryDark,
                            fontWeight: FontWeight.w700,
                            height: 1.3,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              FilledButton.icon(
                onPressed: _modelReady && !_busy ? _fromCamera : null,
                icon: const Icon(Icons.camera_alt_outlined),
                label: const Text('Ambil Foto'),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: _modelReady && !_busy ? _fromGallery : null,
                icon: const Icon(Icons.photo_library_outlined),
                label: const Text('Pilih dari Galeri'),
              ),

              const SizedBox(height: 18),
              Card(
                color: AppColors.peachSoft,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Icon(
                        _modelError == null
                            ? (_modelReady
                                ? Icons.check_circle_outline
                                : Icons.hourglass_top)
                            : Icons.error_outline,
                        color: _modelError == null
                            ? AppColors.success
                            : AppColors.error,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          _modelError ??
                              (_modelReady
                                  ? 'MobileViT-XXS siap digunakan secara offline.'
                                  : 'Memuat model MobileViT-XXS...'),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Kelas: ${diseaseData.keys.join(" • ")}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          if (_busy)
            Positioned.fill(
              child: ColoredBox(
                color: Colors.black.withValues(alpha: .20),
                child: const Center(
                  child: Card(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 22,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircularProgressIndicator(),
                          SizedBox(height: 14),
                          Text('Menganalisis gambar...'),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
