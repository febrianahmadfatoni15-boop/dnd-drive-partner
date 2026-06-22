part of '../main.dart';

class PujoseraPage extends StatelessWidget {
  const PujoseraPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeatureListPage(
      title: 'Komunitas Partner',
      description: 'Pusat informasi komunitas dan program khusus mitra.',
      children: [
        FeatureInfoCard(
          icon: Icons.groups_outlined,
          title: 'Program komunitas',
          subtitle:
              'Kopdar partner aktif setiap Jumat sore di hub Jakarta Pusat.',
        ),
        FeatureInfoCard(
          icon: Icons.event_available_outlined,
          title: 'Event mitra',
          subtitle:
              'Pelatihan layanan dan keselamatan berkendara tersedia minggu ini.',
        ),
      ],
    );
  }
}
