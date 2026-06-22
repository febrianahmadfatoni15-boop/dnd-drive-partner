part of '../main.dart';

class PetunjukArahPage extends StatelessWidget {
  const PetunjukArahPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeatureListPage(
      title: 'Petunjuk Arah',
      description: 'Atur preferensi navigasi dan rute pengantaran.',
      children: [
        FeatureInfoCard(
          icon: Icons.navigation_outlined,
          title: 'Navigasi utama',
          subtitle:
              'Gunakan aplikasi peta bawaan untuk membuka rute pengambilan dan pengantaran.',
        ),
        FeatureInfoCard(
          icon: Icons.route_outlined,
          title: 'Optimasi rute',
          subtitle:
              'Rute akan disesuaikan dengan lokasi pesanan ketika fitur lokasi aktif.',
        ),
      ],
    );
  }
}
