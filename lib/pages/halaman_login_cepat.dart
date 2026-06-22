part of '../main.dart';

class QuickLoginPage extends StatefulWidget {
  const QuickLoginPage({super.key});

  static const routeName = '/quick-login';

  @override
  State<QuickLoginPage> createState() => _QuickLoginPageState();
}

class _QuickLoginPageState extends State<QuickLoginPage> {
  void openAccountLogin() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const AccountLoginPage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FA),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              children: [
                const QuickLoginHeader(),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final height = constraints.maxHeight;
                      final isShort = height < 620;
                      final horizontalPadding = constraints.maxWidth < 430
                          ? 80.0
                          : 96.0;

                      return SingleChildScrollView(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: horizontalPadding,
                          ),
                          child: Column(
                            children: [
                              SizedBox(height: isShort ? 36 : 72),
                              const DriverOnlyBrand(),
                              SizedBox(height: isShort ? 40 : 58),
                              Text(
                                'Halo, FEBRIAN AHMAD FATONI',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: isShort ? 20 : 26,
                                  color: LoginPage.ink,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'Siapkan rute kerja dan mulai menerima order.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Color(0xFF607178),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: isShort ? 46 : 80),
                              SizedBox(
                                width: double.infinity,
                                height: isShort ? 72 : 84,
                                child: FilledButton(
                                  onPressed: openAccountLogin,
                                  style: FilledButton.styleFrom(
                                    backgroundColor: LoginPage.orange,
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 34,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(Icons.login_rounded, size: 38),
                                      Expanded(
                                        child: Center(
                                          child: Text(
                                            'Masuk ke Area Kerja',
                                            style: const TextStyle(
                                              fontSize: 22,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 44),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(height: isShort ? 42 : 96),
                              const DividerWithText(text: 'Atau'),
                              SizedBox(height: isShort ? 46 : 72),
                              TextButton(
                                onPressed: () {
                                  showOtherLoginMethods(context);
                                },
                                style: TextButton.styleFrom(
                                  foregroundColor: const Color(0xFF4E7EA6),
                                  textStyle: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                child: const Text('Pilih metode masuk lain'),
                              ),
                              SizedBox(height: isShort ? 120 : 420),
                              const BottomLoginLinks(),
                              const SizedBox(height: 34),
                              const Text(
                                'DND Drive Partner v1.0',
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Color(0xFF767676),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 26),
                            ],
                          ),
                        ),
                      );
                    },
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

class QuickLoginHeader extends StatelessWidget {
  const QuickLoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 116,
      decoration: const BoxDecoration(
        color: Color(0xFFF6F8FA),
        border: Border(bottom: BorderSide(color: Color(0xFFDDE5E7))),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 44),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Area Partner',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w700,
              color: Color(0xFF202020),
            ),
          ),
          Text(
            'Pusat Bantuan',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xFF202020),
            ),
          ),
        ],
      ),
    );
  }
}

class DriverOnlyBrand extends StatelessWidget {
  const DriverOnlyBrand({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(width: 230, height: 154, child: FoodBagLogo());
  }
}

class DividerWithText extends StatelessWidget {
  const DividerWithText({required this.text, super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(color: Color(0xFFE4E4E4))),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 20,
              color: Color(0xFF7E7E7E),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const Expanded(child: Divider(color: Color(0xFFE4E4E4))),
      ],
    );
  }
}

class BottomLoginLinks extends StatelessWidget {
  const BottomLoginLinks({super.key});

  @override
  Widget build(BuildContext context) {
    const linkStyle = TextStyle(
      fontSize: 18,
      color: Color(0xFF4E7EA6),
      fontWeight: FontWeight.w700,
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: TextButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const AccountLoginPage(),
                ),
              );
            },
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFF4E7EA6),
              padding: const EdgeInsets.symmetric(horizontal: 8),
            ),
            child: const Text(
              'Akun lain',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: linkStyle,
            ),
          ),
        ),
        Container(width: 1, height: 34, color: const Color(0xFFE2E2E2)),
        Flexible(
          child: TextButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const RegisterPage()),
              );
            },
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFF4E7EA6),
              padding: const EdgeInsets.symmetric(horizontal: 8),
            ),
            child: const Text(
              'Daftar',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: linkStyle,
            ),
          ),
        ),
      ],
    );
  }
}
