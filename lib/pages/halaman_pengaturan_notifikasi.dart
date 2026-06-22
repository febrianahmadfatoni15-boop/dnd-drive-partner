part of '../main.dart';

class PengaturanNotifikasiPage extends StatefulWidget {
  const PengaturanNotifikasiPage({super.key});

  @override
  State<PengaturanNotifikasiPage> createState() =>
      _PengaturanNotifikasiPageState();
}

class _PengaturanNotifikasiPageState extends State<PengaturanNotifikasiPage> {
  bool pesanan = true;
  bool promo = true;
  bool sistem = false;

  @override
  void initState() {
    super.initState();
    loadSettings();
  }

  Future<void> loadSettings() async {
    final values = await Future.wait([
      LocalAppStore.getBool(LocalAppStore.notificationOrdersKey, true),
      LocalAppStore.getBool(LocalAppStore.notificationPromoKey, true),
      LocalAppStore.getBool(LocalAppStore.notificationSystemKey, false),
    ]);
    if (!mounted) return;
    setState(() {
      pesanan = values[0];
      promo = values[1];
      sistem = values[2];
    });
  }

  Future<void> setNotification(String key, bool value) async {
    await LocalAppStore.setBool(key, value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF202124),
        title: const Text('Pengaturan Notifikasi'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          NotificationSwitchTile(
            title: 'Notifikasi Pesanan',
            subtitle:
                'Terima pemberitahuan pesanan masuk dan pembaruan status.',
            value: pesanan,
            onChanged: (value) {
              setState(() => pesanan = value);
              setNotification(LocalAppStore.notificationOrdersKey, value);
            },
          ),
          NotificationSwitchTile(
            title: 'Promo dan Insentif',
            subtitle: 'Info misi, bonus, dan program khusus driver.',
            value: promo,
            onChanged: (value) {
              setState(() => promo = value);
              setNotification(LocalAppStore.notificationPromoKey, value);
            },
          ),
          NotificationSwitchTile(
            title: 'Sistem',
            subtitle: 'Pembaruan aplikasi, keamanan, dan info operasional.',
            value: sistem,
            onChanged: (value) {
              setState(() => sistem = value);
              setNotification(LocalAppStore.notificationSystemKey, value);
            },
          ),
        ],
      ),
    );
  }
}

class NotificationSwitchTile extends StatelessWidget {
  const NotificationSwitchTile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    super.key,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Color(0xFF777777),
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: LoginPage.orange,
          ),
        ],
      ),
    );
  }
}
