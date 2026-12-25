import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/brand_widgets.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 28, 18, 24),
        children: [
          const Center(child: PawBadge(size: 70)),
          const SizedBox(height: 14),
          const Center(
            child: Text(
              'CatSkinAI',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          const SizedBox(height: 4),
          const Center(
            child: Text(
              'Versi 1.0.0',
              style: TextStyle(color: AppColors.textMuted),
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'CatSkinAI adalah aplikasi skrining awal berbasis Mobile Vision '
            'Transformer (MobileViT-XXS) untuk membantu mengklasifikasikan '
            'citra kulit kucing ke dalam kelas Flea, Health, Ringworm, dan Scabies.',
            textAlign: TextAlign.center,
            style: TextStyle(height: 1.5),
          ),
          const SizedBox(height: 24),
          const _AboutTile(
            icon: Icons.help_outline,
            title: 'Cara Penggunaan',
            subtitle:
                'Ambil atau pilih foto area kulit kucing, pastikan pencahayaan cukup, lalu tunggu hasil klasifikasi.',
          ),
          const _AboutTile(
            icon: Icons.warning_amber_outlined,
            title: 'Disclaimer',
            subtitle:
                'Aplikasi hanya untuk skrining awal dan edukasi, bukan pengganti diagnosis dokter hewan.',
          ),
          const _AboutTile(
            icon: Icons.groups_outlined,
            title: 'Tentang Kami',
            subtitle:
                'Dikembangkan sebagai bagian dari Tugas Akhir implementasi MobileViT untuk klasifikasi penyakit kulit pada kucing.',
          ),
          const SizedBox(height: 12),
          Card(
            color: AppColors.peachSoft,
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Text(
                'Model berjalan secara offline menggunakan TensorFlow Lite. '
                'Data foto tidak perlu dikirim ke server untuk proses inferensi.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AboutTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _AboutTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.peach,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppColors.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}
