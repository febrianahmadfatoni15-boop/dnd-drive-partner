part of '../main.dart';

class RiwayatPesananPage extends StatefulWidget {
  const RiwayatPesananPage({super.key});

  @override
  State<RiwayatPesananPage> createState() => _RiwayatPesananPageState();
}

class _RiwayatPesananPageState extends State<RiwayatPesananPage> {
  final repository = AppFeaturesRepository();
  late Future<List<Map<String, dynamic>>> ordersFuture;

  @override
  void initState() {
    super.initState();
    ordersFuture = repository.fetchOrderHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF202124),
        title: const Text('Riwayat Pesanan'),
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: ordersFuture,
        builder: (context, snapshot) {
          final orders = snapshot.data ?? [];
          if (orders.isEmpty) {
            return const Padding(
              padding: EdgeInsets.all(20),
              child: FeatureInfoCard(
                icon: Icons.receipt_long_outlined,
                title: 'Belum ada riwayat pesanan',
                subtitle:
                    'Simpan pengaturan pesanan searah aktif untuk mencatat riwayat order.',
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: orders.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final order = orders[index];
              return FeatureInfoCard(
                icon: Icons.receipt_long_outlined,
                title:
                    '${order['merchant'] ?? 'Order'} - ${order['earning'] ?? 'Rp0'}',
                subtitle:
                    '${order['route'] ?? '-'} - ${order['status'] ?? 'Selesai'}',
              );
            },
          );
        },
      ),
    );
  }
}
