part of '../main.dart';

class BantuanPage extends StatelessWidget {
  const BantuanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeatureListPage(
      title: 'Bantuan',
      description:
          'Pusat bantuan untuk kendala akun, pesanan, saldo, dan operasional.',
      children: [
        FeatureInfoCard(
          icon: Icons.support_agent_outlined,
          title: 'Hubungi bantuan driver',
          subtitle:
              'Tim bantuan aktif setiap hari pukul 08.00-22.00 melalui menu Feedback.',
          showBadge: true,
        ),
        FeatureInfoCard(
          icon: Icons.help_outline,
          title: 'Pertanyaan umum',
          subtitle:
              'Lihat solusi cepat untuk masalah yang sering dialami driver.',
        ),
        FeatureInfoCard(
          icon: Icons.report_problem_outlined,
          title: 'Laporkan kendala',
          subtitle:
              'Buka Pengaturan > Feedback untuk mengirim laporan dan menyimpan riwayatnya.',
        ),
      ],
    );
  }
}
