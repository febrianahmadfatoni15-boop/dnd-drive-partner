part of '../main.dart';

class EmptyDatabaseState extends StatelessWidget {
  const EmptyDatabaseState({required this.onRegister, super.key});

  final VoidCallback onRegister;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.storage_outlined, size: 72, color: Colors.grey),
          const SizedBox(height: 18),
          const Text(
            'Belum ada data driver di Supabase.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          const Text(
            'Buat akun baru agar data tersimpan di tabel users.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 26),
          FilledButton(
            onPressed: onRegister,
            child: const Text('Daftar Sekarang'),
          ),
        ],
      ),
    );
  }
}

class UserAccountTile extends StatelessWidget {
  const UserAccountTile({
    required this.user,
    required this.onTap,
    this.onDelete,
    super.key,
  });

  final DriverUser user;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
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
          if (user.phone != null && user.phone!.isNotEmpty) user.phone!,
        ].join('  |  '),
      ),
      trailing: onDelete == null
          ? const Icon(Icons.chevron_right)
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: 'Hapus akun',
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete_outline),
                ),
                const Icon(Icons.chevron_right),
              ],
            ),
    );
  }
}

class DriverTextField extends StatelessWidget {
  const DriverTextField({
    required this.controller,
    required this.label,
    required this.icon,
    this.validator,
    this.keyboardType,
    this.maxLines = 1,
    this.obscureText = false,
    this.suffixIcon,
    super.key,
  });

  final TextEditingController controller;
  final String label;
  final IconData icon;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final int maxLines;
  final bool obscureText;
  final Widget? suffixIcon;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      maxLines: maxLines,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        suffixIcon: suffixIcon,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
