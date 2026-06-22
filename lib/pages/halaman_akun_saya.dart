part of '../main.dart';

class AkunSayaPage extends StatefulWidget {
  const AkunSayaPage({this.user, super.key});

  final DriverUser? user;

  @override
  State<AkunSayaPage> createState() => _AkunSayaPageState();
}

class _AkunSayaPageState extends State<AkunSayaPage> {
  final repository = UsersRepository();
  late Future<DriverUser?> accountFuture;
  DriverUser? currentUser;
  bool quickLoginEnabled = true;
  bool biometricEnabled = true;

  @override
  void initState() {
    super.initState();
    currentUser = widget.user;
    accountFuture = loadAccount();
    loadPreferences();
  }

  Future<void> loadPreferences() async {
    final values = await Future.wait([
      LocalAppStore.getBool(LocalAppStore.quickLoginKey, true),
      LocalAppStore.getBool(LocalAppStore.biometricKey, true),
    ]);
    if (!mounted) return;
    setState(() {
      quickLoginEnabled = values[0];
      biometricEnabled = values[1];
    });
  }

  Future<DriverUser?> loadAccount() async {
    if (currentUser?.id == null && currentUser != null) return currentUser;
    final users = await repository.fetchUsers();
    if (users.isEmpty) return currentUser;
    if (currentUser?.id != null) {
      for (final user in users) {
        if (user.id == currentUser!.id) {
          currentUser = user;
          return currentUser;
        }
      }
    }
    currentUser = users.first;
    return currentUser;
  }

  Future<void> reload() async {
    setState(() {
      accountFuture = loadAccount();
    });
  }

  Future<void> editAccount(DriverUser user) async {
    final changed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (context) => UserEditorSheet(user: user),
    );
    if (changed == true) await reload();
  }

  Future<void> changePassword(DriverUser user) async {
    final oldPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    bool showOldPassword = false;
    bool showNewPassword = false;
    bool showConfirmPassword = false;

    final changed = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          Widget passwordVisibilityButton({
            required bool isVisible,
            required VoidCallback onPressed,
            required String visibleTooltip,
            required String hiddenTooltip,
          }) {
            return IconButton(
              tooltip: isVisible ? visibleTooltip : hiddenTooltip,
              onPressed: onPressed,
              icon: Icon(
                isVisible
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
              ),
            );
          }

          return AlertDialog(
            title: const Text('Ubah Password'),
            content: Form(
              key: formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      controller: oldPasswordController,
                      autofocus: true,
                      obscureText: !showOldPassword,
                      decoration: InputDecoration(
                        labelText: 'Password lama',
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: passwordVisibilityButton(
                          isVisible: showOldPassword,
                          visibleTooltip: 'Sembunyikan password lama',
                          hiddenTooltip: 'Lihat password lama',
                          onPressed: () {
                            setDialogState(
                              () => showOldPassword = !showOldPassword,
                            );
                          },
                        ),
                        border: const OutlineInputBorder(),
                      ),
                      validator: (value) {
                        final text = value?.trim() ?? '';
                        final savedPassword = user.password ?? '';
                        if (text.isEmpty) return 'Password lama wajib diisi';
                        if (savedPassword.isEmpty) {
                          return 'Akun ini belum memiliki password lama';
                        }
                        if (text != savedPassword) {
                          return 'Password lama salah';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: newPasswordController,
                      obscureText: !showNewPassword,
                      decoration: InputDecoration(
                        labelText: 'Password baru',
                        prefixIcon: const Icon(Icons.lock_reset_outlined),
                        suffixIcon: passwordVisibilityButton(
                          isVisible: showNewPassword,
                          visibleTooltip: 'Sembunyikan password baru',
                          hiddenTooltip: 'Lihat password baru',
                          onPressed: () {
                            setDialogState(
                              () => showNewPassword = !showNewPassword,
                            );
                          },
                        ),
                        border: const OutlineInputBorder(),
                      ),
                      validator: (value) {
                        final text = value?.trim() ?? '';
                        if (text.isEmpty) return 'Password baru wajib diisi';
                        if (text.length < 6) {
                          return 'Password minimal 6 karakter';
                        }
                        if (text == oldPasswordController.text.trim()) {
                          return 'Password baru harus berbeda';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: confirmPasswordController,
                      obscureText: !showConfirmPassword,
                      decoration: InputDecoration(
                        labelText: 'Konfirmasi password baru',
                        prefixIcon: const Icon(Icons.lock_reset_outlined),
                        suffixIcon: passwordVisibilityButton(
                          isVisible: showConfirmPassword,
                          visibleTooltip:
                              'Sembunyikan konfirmasi password baru',
                          hiddenTooltip: 'Lihat konfirmasi password baru',
                          onPressed: () {
                            setDialogState(
                              () => showConfirmPassword = !showConfirmPassword,
                            );
                          },
                        ),
                        border: const OutlineInputBorder(),
                      ),
                      validator: (value) {
                        final text = value?.trim() ?? '';
                        if (text.isEmpty) {
                          return 'Konfirmasi password wajib diisi';
                        }
                        if (text != newPasswordController.text.trim()) {
                          return 'Konfirmasi password tidak sama';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Batal'),
              ),
              FilledButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    Navigator.of(context).pop(true);
                  }
                },
                child: const Text('Simpan'),
              ),
            ],
          );
        },
      ),
    );
    if (changed != true) {
      oldPasswordController.dispose();
      newPasswordController.dispose();
      confirmPasswordController.dispose();
      return;
    }

    try {
      await repository.updateUser(
        user.copyWith(password: newPasswordController.text.trim()),
      );
      await reload();
      if (!mounted) return;
      showSimpleMessage('Password berhasil diubah.');
    } catch (e) {
      if (!mounted) return;
      showSimpleMessage('Gagal mengubah password: $e');
    } finally {
      oldPasswordController.dispose();
      newPasswordController.dispose();
      confirmPasswordController.dispose();
    }
  }

  void showSimpleMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> requestDeleteAccount() async {
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Penghapusan Akun'),
        content: const Text(
          'Permintaan penghapusan akun akan diproses oleh admin DND Drive Partner.',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            style: FilledButton.styleFrom(
              backgroundColor: LoginPage.orange,
              foregroundColor: Colors.white,
            ),
            child: const Text('Mengerti'),
          ),
        ],
      ),
    );
  }

  Future<void> logout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Keluar dari akun partner ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: LoginPage.orange,
              foregroundColor: Colors.white,
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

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
                const AccountPageHeader(title: 'Akun Saya'),
                Expanded(
                  child: FutureBuilder<DriverUser?>(
                    future: accountFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (snapshot.hasError) {
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Text(
                              'Gagal memuat akun: ${snapshot.error}',
                              textAlign: TextAlign.center,
                            ),
                          ),
                        );
                      }

                      final user = snapshot.data;
                      if (user == null) {
                        return EmptyDatabaseState(
                          onRegister: () {
                            Navigator.of(context).pushNamed('/register');
                          },
                        );
                      }

                      return ListView(
                        padding: EdgeInsets.zero,
                        children: [
                          const AccountSectionLabel(title: 'Informasi Akun'),
                          AccountSettingTile(
                            title: 'Ubah Password',
                            onTap: () => changePassword(user),
                          ),
                          AccountSettingTile(
                            title: 'No. Handphone',
                            value: user.phone?.isNotEmpty == true
                                ? user.phone!
                                : '-',
                            onTap: () => editAccount(user),
                          ),
                          AccountSettingTile(
                            title: 'Email',
                            value: user.email,
                            onTap: () => editAccount(user),
                          ),
                          const SizedBox(height: 18),
                          AccountSwitchTile(
                            title: 'Masuk Instan',
                            badge: 'Baru',
                            subtitle:
                                'Izinkan masuk instan di perangkat ini untuk akun ${displayName(user, short: true)}.',
                            value: quickLoginEnabled,
                            onChanged: (value) {
                              setState(() => quickLoginEnabled = value);
                              LocalAppStore.setBool(
                                LocalAppStore.quickLoginKey,
                                value,
                              );
                            },
                          ),
                          const SizedBox(height: 18),
                          AccountSwitchTile(
                            title: 'Autentikasi Biometrik',
                            subtitle:
                                'Data biometrik hanya tersimpan di perangkatmu, bukan di server aplikasi.',
                            value: biometricEnabled,
                            onChanged: (value) {
                              setState(() => biometricEnabled = value);
                              LocalAppStore.setBool(
                                LocalAppStore.biometricKey,
                                value,
                              );
                            },
                          ),
                          const SizedBox(height: 18),
                          AccountSettingTile(
                            title: 'Ajukan Penghapusan Akun',
                            onTap: requestDeleteAccount,
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(48, 50, 48, 32),
                            child: OutlinedButton(
                              onPressed: logout,
                              style: OutlinedButton.styleFrom(
                                foregroundColor: const Color(0xFF202124),
                                backgroundColor: const Color(0xFFF8FAFC),
                                side: const BorderSide(
                                  color: Color(0xFFD7DEE6),
                                  width: 1.2,
                                ),
                                minimumSize: const Size.fromHeight(76),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(3),
                                ),
                                textStyle: const TextStyle(
                                  fontFamily: 'serif',
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              child: const Text('Log Out'),
                            ),
                          ),
                        ],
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

class AccountPageHeader extends StatelessWidget {
  const AccountPageHeader({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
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
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'serif',
              fontSize: 31,
              fontWeight: FontWeight.w700,
              color: Color(0xFF202124),
            ),
          ),
        ],
      ),
    );
  }
}

class AccountSectionLabel extends StatelessWidget {
  const AccountSectionLabel({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 62,
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      color: const Color(0xFFEFF4F8),
      child: Text(
        title,
        style: const TextStyle(
          fontFamily: 'serif',
          fontSize: 18,
          color: Color(0xFF555B62),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class AccountSettingTile extends StatelessWidget {
  const AccountSettingTile({
    required this.title,
    this.value,
    this.onTap,
    super.key,
  });

  final String title;
  final String? value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 96,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: Color(0xFFE8E8E8))),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'serif',
                    fontSize: 21,
                    color: Color(0xFF202124),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (value != null)
                Flexible(
                  child: Text(
                    value!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontFamily: 'serif',
                      fontSize: 18,
                      color: Color(0xFF777777),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              const SizedBox(width: 12),
              const Icon(
                Icons.chevron_right,
                color: Color(0xFF888888),
                size: 36,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AccountSwitchTile extends StatelessWidget {
  const AccountSwitchTile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    this.badge,
    super.key,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 22, 20, 22),
      color: Colors.white,
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: 'serif',
                            fontSize: 21,
                            color: Color(0xFF202124),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      if (badge != null) ...[
                        const SizedBox(width: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: LoginPage.orange,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            badge!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontFamily: 'serif',
                      fontSize: 16,
                      height: 1.35,
                      color: Color(0xFF6F6F6F),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: Colors.white,
            activeTrackColor: const Color(0xFF2EAF6F),
          ),
        ],
      ),
    );
  }
}
