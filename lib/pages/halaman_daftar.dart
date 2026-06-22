part of '../main.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  static const routeName = '/register';

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final repository = UsersRepository();
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final npwpController = TextEditingController();
  final imagePicker = ImagePicker();
  String? ktpImagePath;
  String? simImagePath;
  String? stnkImagePath;
  bool showPassword = false;
  bool showConfirmPassword = false;
  bool isSaving = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    phoneController.dispose();
    addressController.dispose();
    npwpController.dispose();
    super.dispose();
  }

  Future<void> pickDocumentImage(String type) async {
    final image = await imagePicker.pickImage(source: ImageSource.gallery);
    if (image == null || !mounted) return;

    setState(() {
      switch (type) {
        case 'ktp':
          ktpImagePath = image.path;
          break;
        case 'sim':
          simImagePath = image.path;
          break;
        case 'stnk':
          stnkImagePath = image.path;
          break;
      }
    });
  }

  Future<void> save() async {
    if (!formKey.currentState!.validate()) return;

    setState(() => isSaving = true);
    try {
      final user = await repository.createUser(
        DriverUser(
          name: nameController.text.trim(),
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
          phone: phoneController.text.trim().isEmpty
              ? null
              : phoneController.text.trim(),
          address: addressController.text.trim().isEmpty
              ? null
              : addressController.text.trim(),
          ktpImagePath: ktpImagePath,
          simImagePath: simImagePath,
          stnkImagePath: stnkImagePath,
          npwpNumber: npwpController.text.trim().isEmpty
              ? null
              : npwpController.text.trim(),
        ),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Akun berhasil tersimpan ke Supabase.')),
      );
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => DriverDashboardPage(user: user),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Gagal menyimpan akun: $e')));
    } finally {
      if (mounted) setState(() => isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF202124),
        elevation: 0,
        title: const Text('Daftar Driver'),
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
                  const SizedBox(height: 36),
                  DriverTextField(
                    controller: nameController,
                    label: 'Nama lengkap',
                    icon: Icons.person_outline,
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Nama wajib diisi'
                        : null,
                  ),
                  const SizedBox(height: 18),
                  DriverTextField(
                    controller: emailController,
                    label: 'Email',
                    icon: Icons.mail_outline,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      final text = value?.trim() ?? '';
                      if (text.isEmpty) return 'Email wajib diisi';
                      if (!text.contains('@')) return 'Email tidak valid';
                      return null;
                    },
                  ),
                  const SizedBox(height: 18),
                  DriverTextField(
                    controller: passwordController,
                    label: 'Password',
                    icon: Icons.lock_outline,
                    obscureText: !showPassword,
                    suffixIcon: IconButton(
                      tooltip: showPassword
                          ? 'Sembunyikan password'
                          : 'Lihat password',
                      onPressed: () {
                        setState(() => showPassword = !showPassword);
                      },
                      icon: Icon(
                        showPassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                    ),
                    validator: (value) {
                      final text = value?.trim() ?? '';
                      if (text.isEmpty) return 'Password wajib diisi';
                      if (text.length < 6) {
                        return 'Password minimal 6 karakter';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 18),
                  DriverTextField(
                    controller: confirmPasswordController,
                    label: 'Konfirmasi password',
                    icon: Icons.lock_reset_outlined,
                    obscureText: !showConfirmPassword,
                    suffixIcon: IconButton(
                      tooltip: showConfirmPassword
                          ? 'Sembunyikan konfirmasi password'
                          : 'Lihat konfirmasi password',
                      onPressed: () {
                        setState(
                          () => showConfirmPassword = !showConfirmPassword,
                        );
                      },
                      icon: Icon(
                        showConfirmPassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                    ),
                    validator: (value) {
                      final text = value?.trim() ?? '';
                      if (text.isEmpty) {
                        return 'Konfirmasi password wajib diisi';
                      }
                      if (text != passwordController.text.trim()) {
                        return 'Konfirmasi password tidak sama';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 18),
                  DriverTextField(
                    controller: phoneController,
                    label: 'Nomor HP',
                    icon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 18),
                  DriverTextField(
                    controller: addressController,
                    label: 'Alamat',
                    icon: Icons.location_on_outlined,
                    maxLines: 3,
                  ),
                  const SizedBox(height: 26),
                  const Text(
                    'Dokumen pendukung',
                    style: TextStyle(
                      color: Color(0xFF202124),
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Tambahkan gambar dokumen yang tersedia.',
                    style: TextStyle(color: Color(0xFF5F6368), fontSize: 14),
                  ),
                  const SizedBox(height: 18),
                  DocumentImagePickerCard(
                    title: 'KTP',
                    imagePath: ktpImagePath,
                    icon: Icons.badge_outlined,
                    onPressed: () => pickDocumentImage('ktp'),
                  ),
                  const SizedBox(height: 18),
                  DocumentImagePickerCard(
                    title: 'SIM',
                    imagePath: simImagePath,
                    icon: Icons.credit_card_outlined,
                    onPressed: () => pickDocumentImage('sim'),
                  ),
                  const SizedBox(height: 18),
                  DocumentImagePickerCard(
                    title: 'STNK',
                    imagePath: stnkImagePath,
                    icon: Icons.article_outlined,
                    onPressed: () => pickDocumentImage('stnk'),
                  ),
                  const SizedBox(height: 18),
                  DriverTextField(
                    controller: npwpController,
                    label: 'Nomor NPWP (jika ada)',
                    icon: Icons.receipt_long_outlined,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    height: 64,
                    child: FilledButton(
                      onPressed: isSaving ? null : save,
                      style: FilledButton.styleFrom(
                        backgroundColor: LoginPage.orange,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      child: Text(
                        isSaving ? 'Menyimpan...' : 'Simpan dan Masuk',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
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

class DocumentImagePickerCard extends StatelessWidget {
  const DocumentImagePickerCard({
    super.key,
    required this.title,
    required this.icon,
    required this.onPressed,
    this.imagePath,
  });

  final String title;
  final IconData icon;
  final VoidCallback onPressed;
  final String? imagePath;

  @override
  Widget build(BuildContext context) {
    final hasImage = imagePath != null && imagePath!.isNotEmpty;

    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: const Color(0xFF202124),
        side: const BorderSide(color: Color(0xFFE0E3E7)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      ),
      child: Row(
        children: [
          Icon(icon, color: LoginPage.orange),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  hasImage ? 'Gambar sudah ditambahkan' : 'Tambah gambar',
                  style: TextStyle(
                    color: hasImage
                        ? const Color(0xFF137333)
                        : const Color(0xFF5F6368),
                    fontSize: 14,
                    fontWeight: hasImage ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            hasImage ? Icons.check_circle_outline : Icons.add_photo_alternate,
            color: hasImage ? const Color(0xFF137333) : LoginPage.orange,
          ),
        ],
      ),
    );
  }
}
