part of '../main.dart';

class HubPage extends StatelessWidget {
  const HubPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeatureListPage(
      title: 'Hub',
      description: 'Informasi titik hub dan pusat bantuan operasional driver.',
      children: [
        FeatureInfoCard(
          icon: Icons.store_mall_directory_outlined,
          title: 'Hub Jakarta Pusat',
          subtitle:
              'Jl. Sudirman No. 21 - layanan atribut, verifikasi, dan bantuan akun.',
        ),
        FeatureInfoCard(
          icon: Icons.schedule,
          title: 'Jam operasional',
          subtitle: 'Senin-Jumat 09.00-17.00, Sabtu 09.00-13.00. Minggu libur.',
        ),
        FeatureInfoCard(
          icon: Icons.phone_in_talk_outlined,
          title: 'Kontak hub',
          subtitle: 'Hubungi 021-555-0101 untuk antrean bantuan operasional.',
        ),
      ],
    );
  }
}
