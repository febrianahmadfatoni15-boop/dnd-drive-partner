part of '../main.dart';

class InformasiPage extends StatelessWidget {
  const InformasiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeatureListPage(
      title: 'Informasi',
      description: 'Informasi aplikasi dan akun DND Drive Partner.',
      children: [
        FeatureInfoCard(
          icon: Icons.info_outline,
          title: 'DND Drive Partner',
          subtitle:
              'Aplikasi partner perjalanan untuk simulasi layanan operasional berbasis Flutter dan Supabase.',
        ),
        FeatureInfoCard(
          icon: Icons.verified_outlined,
          title: 'Versi',
          subtitle: 'v1.0',
        ),
      ],
    );
  }
}
