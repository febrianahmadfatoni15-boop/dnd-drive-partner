part of '../main.dart';

class ProfilSayaPage extends StatefulWidget {
  const ProfilSayaPage({this.user, super.key});

  final DriverUser? user;

  @override
  State<ProfilSayaPage> createState() => _ProfilSayaPageState();
}

class _ProfilSayaPageState extends State<ProfilSayaPage> {
  final repository = UsersRepository();
  final imagePicker = ImagePicker();
  late Future<DriverUser?> profileFuture;
  DriverUser? currentUser;
  bool isSavingPhoto = false;

  @override
  void initState() {
    super.initState();
    currentUser = widget.user;
    profileFuture = loadProfile();
  }

  Future<DriverUser?> loadProfile() async {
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

  Future<void> pickProfilePhoto() async {
    final user = currentUser;
    if (user?.id == null) {
      showMessage('Akun belum siap untuk menyimpan foto profil.');
      return;
    }

    final image = await imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 58,
      maxWidth: 480,
      maxHeight: 480,
    );
    if (image == null || !mounted) return;

    setState(() => isSavingPhoto = true);
    try {
      final bytes = await image.readAsBytes();
      final dataUrl = 'data:image/jpeg;base64,${base64Encode(bytes)}';
      final updated = await repository.updateUser(
        user!.copyWith(profileImageData: dataUrl),
      );
      final savedOnline = updated.profileImageData?.isNotEmpty == true;
      final displayedUser = updated.copyWith(profileImageData: dataUrl);

      if (!mounted) return;
      setState(() {
        currentUser = displayedUser;
        profileFuture = Future.value(displayedUser);
      });
      showMessage(
        savedOnline
            ? 'Foto profil berhasil diperbarui.'
            : 'Foto tampil di perangkat ini. Jalankan SQL Supabase agar tersimpan online.',
      );
    } catch (e) {
      if (!mounted) return;
      showMessage('Gagal menyimpan foto profil: $e');
    } finally {
      if (mounted) setState(() => isSavingPhoto = false);
    }
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return FeatureListPage(
      title: 'Profil Saya',
      description: 'Kelola informasi profil driver yang tampil di aplikasi.',
      children: [
        FutureBuilder<DriverUser?>(
          future: profileFuture,
          builder: (context, snapshot) {
            final user = snapshot.data ?? currentUser;
            if (snapshot.connectionState == ConnectionState.waiting &&
                user == null) {
              return const Center(child: CircularProgressIndicator());
            }

            return Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      ProfileAvatar(
                        imageData: user?.profileImageData,
                        radius: 54,
                        iconSize: 62,
                      ),
                      Material(
                        color: LoginPage.orange,
                        shape: const CircleBorder(),
                        child: IconButton(
                          tooltip: 'Ubah foto profil',
                          onPressed: isSavingPhoto ? null : pickProfilePhoto,
                          icon: const Icon(
                            Icons.photo_camera_outlined,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    displayName(user),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    user?.role ?? 'Driver',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Color(0xFF777777),
                    ),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: isSavingPhoto ? null : pickProfilePhoto,
                      icon: const Icon(Icons.image_outlined),
                      label: Text(
                        isSavingPhoto ? 'Menyimpan foto...' : 'Pilih Foto',
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor: LoginPage.orange,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        const FeatureInfoCard(
          icon: Icons.badge_outlined,
          title: 'Data profil aktif',
          subtitle:
              'Foto profil, nama, nomor HP, dan alamat tersimpan di data akun driver.',
        ),
      ],
    );
  }
}

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    this.imageData,
    this.radius = 44,
    this.iconSize = 54,
    super.key,
  });

  final String? imageData;
  final double radius;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final raw = imageData;
    if (raw != null && raw.isNotEmpty) {
      final encoded = raw.contains(',') ? raw.split(',').last : raw;
      return CircleAvatar(
        radius: radius,
        backgroundColor: const Color(0xFFE4EEF8),
        backgroundImage: MemoryImage(base64Decode(encoded)),
      );
    }

    return CircleAvatar(
      radius: radius,
      backgroundColor: const Color(0xFFE4EEF8),
      child: Icon(Icons.person, size: iconSize, color: LoginPage.orange),
    );
  }
}
