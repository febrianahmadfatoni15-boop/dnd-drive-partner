part of '../main.dart';

class PengaturanSistemPage extends StatelessWidget {
  const PengaturanSistemPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeatureListPage(
      title: 'Pengaturan Sistem',
      description:
          'Pengaturan aplikasi, keamanan, cache, dan preferensi sistem.',
      children: [
        FeatureInfoCard(
          icon: Icons.security_outlined,
          title: 'Keamanan akun',
          subtitle: 'Pantau perangkat masuk dan jaga keamanan akun partner.',
        ),
        FeatureInfoCard(
          icon: Icons.storage_outlined,
          title: 'Penyimpanan aplikasi',
          subtitle: 'Bersihkan cache jika aplikasi terasa lambat.',
        ),
        FeatureInfoCard(
          icon: Icons.system_update_alt_outlined,
          title: 'Versi aplikasi',
          subtitle: 'DND Drive Partner v1.0',
        ),
      ],
    );
  }
}
