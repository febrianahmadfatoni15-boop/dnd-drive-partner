part of '../main.dart';

class PoinPenaltiPage extends StatelessWidget {
  const PoinPenaltiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeatureListPage(
      title: 'Poin Penalti',
      description:
          'Pantau pelanggaran, poin penalti, dan status performa akun.',
      children: [
        FeatureInfoCard(
          icon: Icons.verified_user_outlined,
          title: 'Poin penalti: 0',
          subtitle:
              'Pertahankan performa baik dengan menyelesaikan pesanan sesuai standar.',
        ),
        FeatureInfoCard(
          icon: Icons.rule_outlined,
          title: 'Riwayat pelanggaran',
          subtitle:
              'Akun dalam status baik. Riwayat pelanggaran akan tercatat otomatis bila ada evaluasi.',
        ),
      ],
    );
  }
}
