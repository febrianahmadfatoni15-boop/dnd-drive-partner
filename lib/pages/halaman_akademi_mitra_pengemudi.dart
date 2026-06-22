part of '../main.dart';

class AkademiMitraPengemudiPage extends StatelessWidget {
  const AkademiMitraPengemudiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeatureListPage(
      title: 'Kelas Partner',
      description:
          'Materi singkat untuk meningkatkan kualitas perjalanan dan layanan.',
      children: [
        FeatureInfoCard(
          icon: Icons.school_outlined,
          title: 'Panduan menerima order',
          subtitle:
              'Pelajari alur menerima, mengambil, dan menyelesaikan order.',
        ),
        FeatureInfoCard(
          icon: Icons.security_outlined,
          title: 'Keamanan berkendara',
          subtitle: 'Tips menjaga keselamatan dan pelayanan saat bekerja.',
        ),
        FeatureInfoCard(
          icon: Icons.workspace_premium_outlined,
          title: 'Standar layanan',
          subtitle:
              'Jaga rating dengan komunikasi yang baik dan penyelesaian pesanan tepat waktu.',
        ),
      ],
    );
  }
}
