part of '../main.dart';

class AccountLoginPage extends StatefulWidget {
  const AccountLoginPage({super.key});

  static const routeName = '/account-login';

  @override
  State<AccountLoginPage> createState() => _AccountLoginPageState();
}

class _AccountLoginPageState extends State<AccountLoginPage> {
  final repository = UsersRepository();
  final formKey = GlobalKey<FormState>();
  final identifierController = TextEditingController();
  final passwordController = TextEditingController();
  DriverUser? selectedUser;
  bool isPasswordStep = false;
  bool isLoading = false;

  @override
  void dispose() {
    identifierController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> submitIdentifier() async {
    if (!formKey.currentState!.validate()) return;

    setState(() => isLoading = true);
    try {
      final identifier = identifierController.text.trim().toLowerCase();
      final users = await repository.fetchUsers();
      final matchedUsers = users.where((user) {
        final email = user.email.trim().toLowerCase();
        final phone = (user.phone ?? '').replaceAll(RegExp(r'\s+'), '');
        final normalizedIdentifier = identifier.replaceAll(RegExp(r'\s+'), '');
        return email == identifier || phone == normalizedIdentifier;
      }).toList();

      if (!mounted) return;
      if (matchedUsers.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Email atau nomor HP tidak ditemukan.')),
        );
        return;
      }

      setState(() {
        selectedUser = matchedUsers.first;
        isPasswordStep = true;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Gagal memuat akun: $e')));
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  void submitPassword() {
    if (!formKey.currentState!.validate()) return;

    final user = selectedUser;
    final savedPassword = user?.password ?? '';
    if (user == null || savedPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Akun ini belum memiliki password.')),
      );
      return;
    }

    if (passwordController.text.trim() != savedPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password salah. Coba lagi.')),
      );
      return;
    }

    openDashboard(user);
  }

  void openDashboard(DriverUser user) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => DriverDashboardPage(user: user)),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF202124),
        title: const Text('Login Driver'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const DriverOnlyBrand(),
                  const SizedBox(height: 28),
                  Text(
                    isPasswordStep ? 'Masukkan Password' : 'Masuk ke Akun',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: LoginPage.ink,
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    isPasswordStep
                        ? displayName(selectedUser)
                        : 'Gunakan email atau nomor HP yang terdaftar.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Color(0xFF607178),
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 32),
                  if (!isPasswordStep)
                    DriverTextField(
                      controller: identifierController,
                      label: 'Email atau nomor HP',
                      icon: Icons.account_circle_outlined,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Email atau nomor HP wajib diisi';
                        }
                        return null;
                      },
                    )
                  else
                    DriverTextField(
                      controller: passwordController,
                      label: 'Password',
                      icon: Icons.lock_outline,
                      obscureText: true,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Password wajib diisi';
                        }
                        return null;
                      },
                    ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 58,
                    child: FilledButton(
                      onPressed: isLoading
                          ? null
                          : isPasswordStep
                          ? submitPassword
                          : submitIdentifier,
                      style: FilledButton.styleFrom(
                        backgroundColor: LoginPage.orange,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        isLoading
                            ? 'Memuat...'
                            : isPasswordStep
                            ? 'Masuk'
                            : 'Lanjut',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  if (isPasswordStep) ...[
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          isPasswordStep = false;
                          selectedUser = null;
                          passwordController.clear();
                        });
                      },
                      child: const Text('Ganti email atau nomor HP'),
                    ),
                  ],
                  const SizedBox(height: 18),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const RegisterPage(),
                        ),
                      );
                    },
                    child: const Text('Belum punya akun? Daftar'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class PasswordLoginDialog extends StatefulWidget {
  const PasswordLoginDialog({super.key});

  @override
  State<PasswordLoginDialog> createState() => _PasswordLoginDialogState();
}

class _PasswordLoginDialogState extends State<PasswordLoginDialog> {
  final formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    passwordController.dispose();
    super.dispose();
  }

  void submit() {
    if (!formKey.currentState!.validate()) return;
    Navigator.of(context).pop(passwordController.text);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Masukkan Password'),
      content: Form(
        key: formKey,
        child: TextFormField(
          controller: passwordController,
          autofocus: true,
          obscureText: true,
          decoration: const InputDecoration(
            labelText: 'Password',
            prefixIcon: Icon(Icons.lock_outline),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Password wajib diisi';
            }
            return null;
          },
          onFieldSubmitted: (_) => submit(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: submit,
          style: FilledButton.styleFrom(
            backgroundColor: LoginPage.orange,
            foregroundColor: Colors.white,
          ),
          child: const Text('Masuk'),
        ),
      ],
    );
  }
}
