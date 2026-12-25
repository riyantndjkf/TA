import 'dart:io';

import 'package:flutter/material.dart';

import '../data/disease_data.dart';
import '../theme/app_theme.dart';
import '../widgets/brand_widgets.dart';

class DiseaseDetailScreen extends StatelessWidget {
  final String label;
  final String? imagePath;

  const DiseaseDetailScreen({
    super.key,
    required this.label,
    this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    final info = getDiseaseInfo(label);

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Penyakit')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 4, 18, 28),
        children: [
          if (imagePath != null && File(imagePath!).existsSync())
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: AspectRatio(
                aspectRatio: 1.7,
                child: Image.file(
                  File(imagePath!),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.pinkSoft,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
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
                      Text(info.name, style: Theme.of(context).textTheme.titleLarge),
                      Text(info.subtitle, style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(info.shortDescription),
          const SizedBox(height: 10),
          SectionCard(
            icon: Icons.info_outline,
            title: 'Gejala Umum',
            text: info.symptoms,
          ),
          SectionCard(
            icon: Icons.coronavirus_outlined,
            title: 'Penyebab',
            text: info.cause,
          ),
          SectionCard(
            icon: Icons.medical_services_outlined,
            title: 'Cara Penanganan',
            text: info.handling,
          ),
          SectionCard(
            icon: Icons.shield_outlined,
            title: 'Pencegahan',
            text: info.prevention,
          ),
          const SizedBox(height: 8),
          Card(
            color: AppColors.peachSoft,
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.warning_amber_rounded,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Informasi ini bersifat edukatif. Jangan menentukan obat '
                      'atau terapi hanya berdasarkan hasil aplikasi.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
