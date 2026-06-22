part of '../main.dart';

class AjakTemanBaruPage extends StatefulWidget {
  const AjakTemanBaruPage({super.key});

  @override
  State<AjakTemanBaruPage> createState() => _AjakTemanBaruPageState();
}

class _AjakTemanBaruPageState extends State<AjakTemanBaruPage> {
  final repository = AppFeaturesRepository();
  late Future<int> inviteCountFuture;

  @override
  void initState() {
    super.initState();
    inviteCountFuture = repository.fetchReferralCount();
  }

  Future<void> shareInvite() async {
    await Clipboard.setData(
      const ClipboardData(
        text: 'Gabung sebagai partner DND Drive dengan kode DND-PARTNER',
      ),
    );
    final count = await repository.createReferralInvite(
      referralCode: 'DND-PARTNER',
    );
    setState(() => inviteCountFuture = Future.value(count));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Kode undangan disalin ke clipboard.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FeatureListPage(
      title: 'Ajak Teman Baru',
      description: 'Bagikan undangan ke calon partner operasional baru.',
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Kode referral',
                style: TextStyle(fontSize: 18, color: Color(0xFF777777)),
              ),
              const SizedBox(height: 10),
              const Text(
                'DND-PARTNER',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: shareInvite,
                  icon: const Icon(Icons.share_outlined),
                  label: const Text('Bagikan Undangan'),
                  style: FilledButton.styleFrom(
                    backgroundColor: LoginPage.orange,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
        FutureBuilder<int>(
          future: inviteCountFuture,
          builder: (context, snapshot) {
            final count = snapshot.data ?? 0;
            return FeatureInfoCard(
              icon: Icons.card_giftcard,
              title: 'Undangan terkirim',
              subtitle:
                  '$count undangan sudah dicatat. Bonus referral akan dihitung dari pendaftaran yang valid.',
            );
          },
        ),
      ],
    );
  }
}
