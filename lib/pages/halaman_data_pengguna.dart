part of '../main.dart';

class DataUsersPage extends StatefulWidget {
  const DataUsersPage({super.key});

  @override
  State<DataUsersPage> createState() => _DataUsersPageState();
}

class _DataUsersPageState extends State<DataUsersPage> {
  final repository = UsersRepository();
  late Future<List<DriverUser>> usersFuture;

  @override
  void initState() {
    super.initState();
    refresh();
  }

  void refresh() {
    usersFuture = repository.fetchUsers();
  }

  Future<void> reload() async {
    setState(refresh);
  }

  Future<void> deleteUser(DriverUser user) async {
    if (user.id == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Akun'),
        content: Text('Hapus data ${displayName(user)} dari Supabase?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      await repository.deleteUser(user.id!);
      await reload();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data user berhasil dihapus.')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Gagal menghapus user: $e')));
    }
  }

  Future<void> openEditor([DriverUser? user]) async {
    final changed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (context) => UserEditorSheet(user: user),
    );
    if (changed == true) await reload();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF202124),
        title: const Text('Data Users Supabase'),
        actions: [
          IconButton(onPressed: reload, icon: const Icon(Icons.refresh)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => openEditor(),
        backgroundColor: LoginPage.orange,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: FutureBuilder<List<DriverUser>>(
            future: usersFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }
              final users = snapshot.data ?? [];
              if (users.isEmpty) {
                return EmptyDatabaseState(onRegister: () => openEditor());
              }

              return ListView.separated(
                padding: const EdgeInsets.all(18),
                itemCount: users.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final user = users[index];
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 10,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: const BorderSide(color: Color(0xFFE3E3E3)),
                    ),
                    leading: const CircleAvatar(
                      backgroundColor: LoginPage.orange,
                      foregroundColor: Colors.white,
                      child: Icon(Icons.person),
                    ),
                    title: Text(
                      displayName(user),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    subtitle: Text(
                      [
                        user.email,
                        user.role,
                        if (user.phone != null && user.phone!.isNotEmpty)
                          user.phone!,
                      ].join('  |  '),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () => openEditor(user),
                          icon: const Icon(Icons.edit_outlined),
                        ),
                        IconButton(
                          onPressed: () => deleteUser(user),
                          icon: const Icon(Icons.delete_outline),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

class UserEditorSheet extends StatefulWidget {
  const UserEditorSheet({this.user, super.key});

  final DriverUser? user;

  @override
  State<UserEditorSheet> createState() => _UserEditorSheetState();
}

class _UserEditorSheetState extends State<UserEditorSheet> {
  final repository = UsersRepository();
  final formKey = GlobalKey<FormState>();
  late final TextEditingController nameController;
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  late final TextEditingController phoneController;
  late final TextEditingController addressController;
  String role = 'driver';
  bool isSaving = false;

  @override
  void initState() {
    super.initState();
    final user = widget.user;
    nameController = TextEditingController(text: user?.name ?? '');
    emailController = TextEditingController(text: user?.email ?? '');
    passwordController = TextEditingController();
    phoneController = TextEditingController(text: user?.phone ?? '');
    addressController = TextEditingController(text: user?.address ?? '');
    role = user?.role ?? 'driver';
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    phoneController.dispose();
    addressController.dispose();
    super.dispose();
  }

  Future<void> save() async {
    if (!formKey.currentState!.validate()) return;
    setState(() => isSaving = true);
    final user = DriverUser(
      id: widget.user?.id,
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      password: passwordController.text.trim().isEmpty
          ? null
          : passwordController.text.trim(),
      phone: phoneController.text.trim().isEmpty
          ? null
          : phoneController.text.trim(),
      role: role,
      address: addressController.text.trim().isEmpty
          ? null
          : addressController.text.trim(),
    );

    try {
      if (widget.user == null) {
        await repository.createUser(user);
      } else {
        await repository.updateUser(user);
      }
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Gagal menyimpan: $e')));
    } finally {
      if (mounted) setState(() => isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 22,
        right: 22,
        top: 22,
        bottom: MediaQuery.of(context).viewInsets.bottom + 22,
      ),
      child: Form(
        key: formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.user == null ? 'Tambah User' : 'Edit User',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 18),
              DriverTextField(
                controller: nameController,
                label: 'Nama',
                icon: Icons.person_outline,
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Nama wajib diisi'
                    : null,
              ),
              const SizedBox(height: 14),
              DriverTextField(
                controller: emailController,
                label: 'Email',
                icon: Icons.mail_outline,
                keyboardType: TextInputType.emailAddress,
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Email wajib diisi'
                    : null,
              ),
              const SizedBox(height: 14),
              DriverTextField(
                controller: passwordController,
                label: widget.user == null
                    ? 'Password'
                    : 'Password baru (opsional)',
                icon: Icons.lock_outline,
                obscureText: true,
                validator: (value) {
                  final text = value?.trim() ?? '';
                  if (widget.user == null && text.isEmpty) {
                    return 'Password wajib diisi';
                  }
                  if (text.isNotEmpty && text.length < 6) {
                    return 'Password minimal 6 karakter';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              DriverTextField(
                controller: phoneController,
                label: 'Nomor HP',
                icon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                initialValue: role,
                decoration: InputDecoration(
                  labelText: 'Role',
                  prefixIcon: const Icon(Icons.badge_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                items: const [
                  DropdownMenuItem(value: 'driver', child: Text('driver')),
                  DropdownMenuItem(value: 'admin', child: Text('admin')),
                  DropdownMenuItem(value: 'customer', child: Text('customer')),
                ],
                onChanged: (value) {
                  if (value != null) setState(() => role = value);
                },
              ),
              const SizedBox(height: 14),
              DriverTextField(
                controller: addressController,
                label: 'Alamat',
                icon: Icons.location_on_outlined,
                maxLines: 3,
              ),
              const SizedBox(height: 22),
              FilledButton(
                onPressed: isSaving ? null : save,
                style: FilledButton.styleFrom(
                  backgroundColor: LoginPage.orange,
                  foregroundColor: Colors.white,
                ),
                child: Text(isSaving ? 'Menyimpan...' : 'Simpan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
