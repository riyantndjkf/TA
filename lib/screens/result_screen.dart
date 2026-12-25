import 'dart:io';

import 'package:flutter/material.dart';

import '../data/disease_data.dart';
import '../models/prediction_result.dart';
import '../services/classifier_service.dart';
import '../theme/app_theme.dart';
import 'disease_detail_screen.dart';

class ResultScreen extends StatelessWidget {
  final PredictionResult result;
  final String imagePath;

  const ResultScreen({
    super.key,
    required this.result,
    required this.imagePath,
  });

  String _pct(double value) => '${(value * 100).toStringAsFixed(0)}%';

  @override
  Widget build(BuildContext context) {
    final info = getDiseaseInfo(result.label);

    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: AspectRatio(
              aspectRatio: 1.9,
              child: Image.file(
                File(imagePath),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 16),

          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.pinkSoft,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFB2AA),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(info.icon, color: AppColors.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        info.name,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        info.subtitle,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.error,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _pct(result.confidence),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),
          Text(
            info.shortDescription,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),
          Text(
            'Inference: ${result.inferenceMs} ms',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 18),

          Text(
            'Probabilitas Model',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 10),
          ...List.generate(
            ClassifierService.labels.length,
            (index) => Padding(
              padding: const EdgeInsets.only(bottom: 9),
              child: Row(
                children: [
                  SizedBox(
                    width: 90,
                    child: Text(
                      ClassifierService.labels[index],
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    child: LinearProgressIndicator(
                      value: result.probabilities[index].clamp(0.0, 1.0),
                      backgroundColor: AppColors.peach,
                      color: AppColors.primary,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 45,
                    child: Text(
                      _pct(result.probabilities[index]),
                      textAlign: TextAlign.right,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 18),
          FilledButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => DiseaseDetailScreen(
                    label: result.label,
                    imagePath: imagePath,
                  ),
                ),
              );
            },
            child: const Text('Lihat Detail'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.refresh),
            label: const Text('Analisis Gambar Lain'),
          ),
          const SizedBox(height: 12),
          const Text(
            'Hasil ini merupakan skrining awal, bukan diagnosis medis. '
            'Jika terdapat gejala atau kondisi memburuk, konsultasikan dengan dokter hewan.',
            style: TextStyle(
              fontSize: 11,
              color: AppColors.textMuted,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
