part of '../main.dart';

class FeedbackPage extends StatefulWidget {
  const FeedbackPage({super.key});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  final repository = AppFeaturesRepository();
  final controller = TextEditingController();
  late Future<List<Map<String, dynamic>>> feedbackFuture;

  @override
  void initState() {
    super.initState();
    feedbackFuture = repository.fetchFeedback();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    final message = controller.text.trim();
    if (message.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tulis feedback terlebih dahulu.')),
      );
      return;
    }
    await repository.createFeedback(message);
    setState(() {
      feedbackFuture = repository.fetchFeedback();
    });
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Feedback berhasil dikirim.')));
    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF202124),
        title: const Text('Feedback'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: controller,
            minLines: 5,
            maxLines: 8,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              hintText: 'Tulis masukan atau kendala yang kamu alami...',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: submit,
            style: FilledButton.styleFrom(
              backgroundColor: LoginPage.orange,
              foregroundColor: Colors.white,
            ),
            child: const Text('Kirim Feedback'),
          ),
          const SizedBox(height: 22),
          FutureBuilder<List<Map<String, dynamic>>>(
            future: feedbackFuture,
            builder: (context, snapshot) {
              final items = snapshot.data ?? [];
              if (items.isEmpty) {
                return const Text(
                  'Belum ada feedback terkirim.',
                  style: TextStyle(color: Color(0xFF777777)),
                );
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Riwayat Feedback',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 10),
                  ...items.map(
                    (item) => Card(
                      child: ListTile(
                        leading: const Icon(Icons.feedback_outlined),
                        title: Text(item['message']?.toString() ?? '-'),
                        subtitle: Text(item['created_at']?.toString() ?? ''),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
