import 'package:flutter/material.dart';

class DiseaseInfo {
  final String name;
  final String subtitle;
  final String shortDescription;
  final String symptoms;
  final String cause;
  final String handling;
  final String prevention;
  final IconData icon;

  const DiseaseInfo({
    required this.name,
    required this.subtitle,
    required this.shortDescription,
    required this.symptoms,
    required this.cause,
    required this.handling,
    required this.prevention,
    required this.icon,
  });
}

const diseaseData = <String, DiseaseInfo>{
  'Scabies': DiseaseInfo(
    name: 'Scabies',
    subtitle: 'Parasit (Tungau)',
    shortDescription:
        'Scabies merupakan gangguan kulit yang berkaitan dengan infestasi tungau. '
        'Lesi dapat tampak sebagai kerak, kemerahan, kebotakan, dan luka akibat garukan.',
    symptoms:
        'Kerak atau keropeng, gatal intens, kemerahan, kebotakan, serta luka garukan. '
        'Area telinga dan wajah sering tampak terdampak.',
    cause:
        'Dapat berkaitan dengan infestasi tungau ektoparasit seperti Sarcoptes scabiei '
        'atau Notoedres cati.',
    handling:
        'Gunakan hasil aplikasi hanya sebagai skrining awal. Pemeriksaan dokter hewan '
        'diperlukan untuk memastikan penyebab dan menentukan terapi yang aman.',
    prevention:
        'Jaga kebersihan lingkungan dan perlengkapan kucing, batasi kontak dengan hewan '
        'yang diduga terinfeksi, dan konsultasikan ke dokter hewan bila muncul gejala.',
    icon: Icons.bug_report_outlined,
  ),
  'Ringworm': DiseaseInfo(
    name: 'Ringworm',
    subtitle: 'Infeksi Jamur',
    shortDescription:
        'Ringworm adalah infeksi jamur dermatofita. Lesi dapat tampak melingkar, '
        'disertai kebotakan, sisik, dan kemerahan.',
    symptoms:
        'Area kebotakan berbentuk melingkar, sisik putih-keabu-abuan, kemerahan, '
        'dan perubahan tekstur kulit atau bulu.',
    cause:
        'Pada kucing, ringworm sering berkaitan dengan jamur dermatofita seperti '
        'Microsporum canis.',
    handling:
        'Konfirmasi diagnosis perlu dilakukan oleh dokter hewan karena beberapa '
        'gangguan kulit dapat memiliki tampilan yang serupa.',
    prevention:
        'Jaga kebersihan area tinggal, kurangi kontak dengan hewan yang terinfeksi, '
        'dan bersihkan benda yang sering bersentuhan dengan kucing.',
    icon: Icons.coronavirus_outlined,
  ),
  'Flea': DiseaseInfo(
    name: 'Flea',
    subtitle: 'Infestasi Kutu',
    shortDescription:
        'Infestasi kutu dapat memicu gatal, kemerahan, luka akibat garukan, '
        'dan pada sebagian kucing dapat berkaitan dengan flea allergy dermatitis.',
    symptoms:
        'Gatal, papula kemerahan, ekskoriasi atau luka garukan, serta bintik gelap '
        'yang dapat menyerupai flea dirt pada area bulu.',
    cause:
        'Dapat disebabkan oleh kutu kucing seperti Ctenocephalides felis.',
    handling:
        'Pemeriksaan dokter hewan membantu memastikan infestasi dan menentukan '
        'penanganan yang sesuai untuk hewan serta lingkungannya.',
    prevention:
        'Jaga kebersihan kandang dan tempat tidur, lakukan pemeriksaan bulu secara rutin, '
        'serta gunakan pencegahan parasit sesuai arahan dokter hewan.',
    icon: Icons.pest_control_outlined,
  ),
  'Health': DiseaseInfo(
    name: 'Healthy',
    subtitle: 'Tidak terindikasi kelas penyakit',
    shortDescription:
        'Model tidak menemukan pola yang paling kuat mengarah ke Flea, Ringworm, '
        'atau Scabies pada gambar ini.',
    symptoms:
        'Tidak ada gejala penyakit spesifik yang dapat disimpulkan hanya dari hasil model.',
    cause:
        'Kelas Health digunakan sebagai pembanding kondisi yang tidak terklasifikasi '
        'sebagai tiga kelas penyakit utama.',
    handling:
        'Jika kucing tetap menunjukkan keluhan, perubahan kulit, gatal, atau kebotakan, '
        'tetap konsultasikan ke dokter hewan meskipun hasil aplikasi menunjukkan Healthy.',
    prevention:
        'Pertahankan kebersihan, nutrisi, pemeriksaan rutin, dan pemantauan kondisi kulit serta bulu.',
    icon: Icons.favorite_outline,
  ),
};

DiseaseInfo getDiseaseInfo(String label) {
  return diseaseData[label] ?? diseaseData['Health']!;
}
