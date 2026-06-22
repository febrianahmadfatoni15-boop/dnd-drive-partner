part of '../main.dart';

Future<void> showOtherLoginMethods(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    barrierColor: Colors.black.withValues(alpha: 0.38),
    constraints: const BoxConstraints(maxWidth: 720),
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
    builder: (context) {
      final height = MediaQuery.sizeOf(context).height;

      return SafeArea(
        top: false,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: height * 0.62),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                OtherLoginMethodTile(
                  icon: Icons.fingerprint,
                  title: 'Masuk dengan Biometrik',
                  onTap: () async {
                    Navigator.of(context).pop();
                    final enabled = await LocalAppStore.getBool(
                      LocalAppStore.biometricKey,
                      true,
                    );
                    if (!context.mounted) return;
                    if (!enabled) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Autentikasi biometrik sedang nonaktif.',
                          ),
                        ),
                      );
                      return;
                    }
                    final users = await UsersRepository().fetchUsers();
                    if (!context.mounted) return;
                    if (users.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Belum ada akun untuk biometrik.'),
                        ),
                      );
                      return;
                    }
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute<void>(
                        builder: (_) => DriverDashboardPage(user: users.first),
                      ),
                    );
                  },
                ),
                OtherLoginMethodTile(
                  icon: Icons.lock_outline,
                  title: 'Masuk dengan Password',
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const AccountLoginPage(),
                      ),
                    );
                  },
                ),
                OtherLoginMethodTile(
                  icon: Icons.phone_android_outlined,
                  title: 'Masuk dengan No. Handphone',
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const AccountLoginPage(),
                      ),
                    );
                  },
                ),
                Container(height: 24, color: const Color(0xFFF4F4F4)),
                SizedBox(
                  height: 96,
                  width: double.infinity,
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFF202124),
                      textStyle: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    child: const Text('Batalkan'),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

class OtherLoginMethodTile extends StatelessWidget {
  const OtherLoginMethodTile({
    required this.icon,
    required this.title,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 106,
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: Color(0xFFE7E7E7))),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 34),
        child: Row(
          children: [
            SizedBox(
              width: 74,
              child: Icon(icon, size: 42, color: const Color(0xFF3B3B3B)),
            ),
            const SizedBox(width: 72),
            Expanded(
              child: Text(
                title,
                textAlign: TextAlign.left,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF202124),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
