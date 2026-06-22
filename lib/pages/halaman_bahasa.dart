part of '../main.dart';

class BahasaPage extends StatefulWidget {
  const BahasaPage({super.key});

  @override
  State<BahasaPage> createState() => _BahasaPageState();
}

class _BahasaPageState extends State<BahasaPage> {
  String selected = 'Bahasa Indonesia';

  @override
  void initState() {
    super.initState();
    loadLanguage();
  }

  Future<void> loadLanguage() async {
    final language = await LocalAppStore.getString(
      LocalAppStore.languageKey,
      'Bahasa Indonesia',
    );
    if (!mounted) return;
    setState(() => selected = language);
  }

  Future<void> selectLanguage(String language) async {
    setState(() => selected = language);
    await LocalAppStore.setString(LocalAppStore.languageKey, language);
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Bahasa aktif: $language')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF202124),
        title: const Text('Bahasa'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: ['Bahasa Indonesia', 'English']
            .map(
              (language) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                color: Colors.white,
                child: ListTile(
                  onTap: () => selectLanguage(language),
                  title: Text(
                    language,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  trailing: selected == language
                      ? const Icon(Icons.check_circle, color: LoginPage.orange)
                      : const Icon(Icons.circle_outlined, color: Colors.grey),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
