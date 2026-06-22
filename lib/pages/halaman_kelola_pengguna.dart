part of '../main.dart';

class UsersManagerPage extends StatelessWidget {
  const UsersManagerPage({this.user, super.key});

  final DriverUser? user;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE5E5E5),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              children: [
                Container(
                  height: 112,
                  color: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back, size: 38),
                      ),
                      const SizedBox(width: 26),
                      const Text(
                        'Pengaturan',
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF202124),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    children: [
                      const SettingsSectionHeader(title: 'Akun Saya'),
                      SettingsMenuTile(
                        title: 'Profil Saya',
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => ProfilSayaPage(user: user),
                            ),
                          );
                        },
                      ),
                      SettingsMenuTile(
                        title: 'Akun Saya',
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => AkunSayaPage(user: user),
                            ),
                          );
                        },
                      ),
                      const SettingsSectionHeader(title: 'Pengaturan'),
                      SettingsMenuTile(
                        title: 'Petunjuk Arah',
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const PetunjukArahPage(),
                            ),
                          );
                        },
                      ),
                      SettingsMenuTile(
                        title: 'Pengaturan Notifikasi',
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const PengaturanNotifikasiPage(),
                            ),
                          );
                        },
                      ),
                      SettingsMenuTile(
                        title: 'Pengaturan Sistem',
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const PengaturanSistemPage(),
                            ),
                          );
                        },
                      ),
                      SettingsMenuTile(
                        title: 'Bahasa',
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const BahasaPage(),
                            ),
                          );
                        },
                      ),
                      const SettingsSectionHeader(title: 'Bantuan'),
                      SettingsMenuTile(
                        title: 'Feedback',
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const FeedbackPage(),
                            ),
                          );
                        },
                      ),
                      SettingsMenuTile(
                        title: 'Informasi',
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const InformasiPage(),
                            ),
                          );
                        },
                      ),
                      SettingsMenuTile(
                        title: 'Ketentuan Layanan',
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const KetentuanLayananPage(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 80),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
