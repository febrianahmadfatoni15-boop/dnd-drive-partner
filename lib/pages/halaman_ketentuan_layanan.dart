part of '../main.dart';

class KetentuanLayananPage extends StatelessWidget {
  const KetentuanLayananPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeatureListPage(
      title: 'Ketentuan Layanan',
      description: 'Ringkasan ketentuan penggunaan aplikasi driver.',
      children: [
        FeatureInfoCard(
          icon: Icons.description_outlined,
          title: 'Kewajiban driver',
          subtitle:
              'Driver wajib menjaga keamanan akun, menyelesaikan pesanan yang diterima, dan mengikuti aturan layanan.',
        ),
        FeatureInfoCard(
          icon: Icons.privacy_tip_outlined,
          title: 'Privasi data',
          subtitle:
              'Data akun digunakan untuk kebutuhan operasional aplikasi dan pengelolaan layanan.',
        ),
        FeatureInfoCard(
          icon: Icons.gavel_outlined,
          title: 'Penegakan aturan',
          subtitle:
              'Pelanggaran dapat memengaruhi status akun dan akses fitur driver.',
        ),
      ],
    );
  }
}
