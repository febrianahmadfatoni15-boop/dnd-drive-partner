part of '../main.dart';

class NotifikasiPage extends StatefulWidget {
  const NotifikasiPage({super.key});

  @override
  State<NotifikasiPage> createState() => _NotifikasiPageState();
}

class _NotifikasiPageState extends State<NotifikasiPage> {
  final repository = AppFeaturesRepository();
  late Future<List<Map<String, dynamic>>> notificationsFuture;

  @override
  void initState() {
    super.initState();
    notificationsFuture = repository.fetchNotifications();
  }

  Future<void> markAllRead() async {
    await repository.markAllNotificationsRead();
    setState(() => notificationsFuture = repository.fetchNotifications());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF202124),
        title: const Text('Notifikasi'),
        actions: [
          TextButton(
            onPressed: markAllRead,
            child: const Text('Tandai dibaca'),
          ),
        ],
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: notificationsFuture,
        builder: (context, snapshot) {
          final items = snapshot.data ?? [];
          if (items.isEmpty) {
            return const Center(child: Text('Tidak ada notifikasi.'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final item = items[index];
              final read = item['is_read'] == true;
              return FeatureInfoCard(
                icon: read
                    ? Icons.notifications_none
                    : Icons.notifications_active_outlined,
                title: item['title']?.toString() ?? 'Notifikasi',
                subtitle: item['message']?.toString() ?? '-',
                showBadge: !read,
              );
            },
          );
        },
      ),
    );
  }
}
