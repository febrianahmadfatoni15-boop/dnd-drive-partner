part of '../main.dart';

class DriverDashboardPage extends StatefulWidget {
  const DriverDashboardPage({this.user, super.key});

  final DriverUser? user;

  @override
  State<DriverDashboardPage> createState() => _DriverDashboardPageState();
}

class _DriverDashboardPageState extends State<DriverDashboardPage> {
  bool isWorking = false;
  bool isProfileMenuOpen = false;
  bool isRefreshing = false;

  Future<void> refreshDashboard() async {
    setState(() => isRefreshing = true);
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    if (!mounted) return;
    setState(() => isRefreshing = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F6),
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Stack(
              children: [
                RefreshIndicator(
                  color: LoginPage.orange,
                  onRefresh: refreshDashboard,
                  notificationPredicate: (_) => isWorking,
                  child: Column(
                    children: [
                      DriverHeader(
                        user: widget.user,
                        onProfileTap: () {
                          setState(() => isProfileMenuOpen = true);
                        },
                        onRatingTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => InsentifPage(user: widget.user),
                            ),
                          );
                        },
                      ),
                      const OrderTabs(),
                      Expanded(
                        child: DriverEmptyState(
                          isWorking: isWorking,
                          isRefreshing: isRefreshing,
                        ),
                      ),
                      StartWorkButton(
                        isWorking: isWorking,
                        onTap: () => setState(() => isWorking = !isWorking),
                      ),
                    ],
                  ),
                ),
                if (isProfileMenuOpen)
                  ProfileMenuOverlay(
                    user: widget.user,
                    isWorking: isWorking,
                    onClose: () => setState(() => isProfileMenuOpen = false),
                    onWorkChanged: (value) {
                      setState(() => isWorking = value);
                    },
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DriverHeader extends StatelessWidget {
  const DriverHeader({
    required this.onProfileTap,
    required this.onRatingTap,
    this.user,
    super.key,
  });

  final VoidCallback onProfileTap;
  final VoidCallback onRatingTap;
  final DriverUser? user;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 420;
        final avatarRadius = isNarrow ? 26.0 : 32.0;
        final horizontalPadding = isNarrow ? 14.0 : 24.0;

        return Container(
          decoration: const BoxDecoration(
            color: Color(0xFF0F3D44),
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
          ),
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            20,
            horizontalPadding,
            24,
          ),
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: onProfileTap,
                  behavior: HitTestBehavior.opaque,
                  child: Row(
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          ProfileAvatar(
                            radius: avatarRadius,
                            iconSize: isNarrow ? 32 : 40,
                            imageData: user?.profileImageData,
                          ),
                          Positioned(
                            top: 0,
                            right: -1,
                            child: Container(
                              width: 14,
                              height: 14,
                              decoration: BoxDecoration(
                                color: LoginPage.orange,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: const Color(0xFF0F3D44),
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: isNarrow ? 10 : 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              displayName(user, short: true),
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: isNarrow ? 21 : 26,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                height: 1,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Belum membuka sesi kerja',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: isNarrow ? 14 : 17,
                                color: const Color(0xFFB9D5D2),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: isNarrow ? 8 : 14),
              DriverMetric(
                icon: Icons.star,
                label: '5.00',
                compact: isNarrow,
                onTap: onRatingTap,
              ),
              Container(
                height: 34,
                margin: EdgeInsets.symmetric(horizontal: isNarrow ? 8 : 16),
                width: 1,
                color: const Color(0xFF2C5960),
              ),
              DriverMetric(
                icon: Icons.bar_chart_rounded,
                label: '0.0%',
                compact: isNarrow,
              ),
            ],
          ),
        );
      },
    );
  }
}

class ProfileMenuOverlay extends StatelessWidget {
  const ProfileMenuOverlay({
    required this.user,
    required this.isWorking,
    required this.onClose,
    required this.onWorkChanged,
    super.key,
  });

  final DriverUser? user;
  final bool isWorking;
  final VoidCallback onClose;
  final ValueChanged<bool> onWorkChanged;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: onClose,
              child: Container(color: Colors.black.withValues(alpha: 0.58)),
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final panelWidth = constraints.maxWidth < 520
                    ? constraints.maxWidth * 0.68
                    : 480.0;

                return Material(
                  color: Colors.white,
                  child: SizedBox(
                    width: panelWidth,
                    height: double.infinity,
                    child: SafeArea(
                      bottom: false,
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(38, 30, 34, 28),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: ProfileAvatar(
                                radius: 58,
                                iconSize: 68,
                                imageData: user?.profileImageData,
                              ),
                            ),
                            const SizedBox(height: 26),
                            Text(
                              displayName(user),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 32,
                                color: Color(0xFF202124),
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 58),
                            ProfileMenuItem(
                              title: 'Status Kerja',
                              onTap: () {
                                onClose();
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => StatusKerjaPage(
                                      isWorking: isWorking,
                                      onWorkChanged: onWorkChanged,
                                    ),
                                  ),
                                );
                              },
                              trailing: Switch(
                                value: isWorking,
                                onChanged: onWorkChanged,
                                activeThumbColor: LoginPage.orange,
                              ),
                            ),
                            ProfileMenuItem(
                              title: 'Pesanan Searah',
                              onTap: () {
                                onClose();
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => const PesananSearahPage(),
                                  ),
                                );
                              },
                            ),
                            ProfileMenuItem(
                              title: 'Pos Operasional',
                              onTap: () {
                                onClose();
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => const HubPage(),
                                  ),
                                );
                              },
                            ),
                            ProfileMenuItem(
                              title: 'Notifikasi',
                              showBadge: true,
                              onTap: () {
                                onClose();
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => const NotifikasiPage(),
                                  ),
                                );
                              },
                            ),
                            ProfileMenuItem(
                              title: 'Saldo Saya',
                              onTap: () {
                                onClose();
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => const SaldoSayaPage(),
                                  ),
                                );
                              },
                            ),
                            ProfileMenuItem(
                              title: 'Insentif',
                              onTap: () {
                                onClose();
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => InsentifPage(user: user),
                                  ),
                                );
                              },
                            ),
                            ProfileMenuItem(
                              title: 'Poin Penalti',
                              onTap: () {
                                onClose();
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => const PoinPenaltiPage(),
                                  ),
                                );
                              },
                            ),
                            ProfileMenuItem(
                              title: 'Riwayat Pesanan',
                              onTap: () {
                                onClose();
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => const RiwayatPesananPage(),
                                  ),
                                );
                              },
                            ),
                            ProfileMenuItem(
                              title: 'Komunitas Partner',
                              onTap: () {
                                onClose();
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => const PujoseraPage(),
                                  ),
                                );
                              },
                            ),
                            ProfileMenuItem(
                              title: 'Ajak Teman Baru',
                              onTap: () {
                                onClose();
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => const AjakTemanBaruPage(),
                                  ),
                                );
                              },
                            ),
                            ProfileMenuItem(
                              title: 'Kelas Partner',
                              onTap: () {
                                onClose();
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) =>
                                        const AkademiMitraPengemudiPage(),
                                  ),
                                );
                              },
                            ),
                            ProfileMenuItem(
                              title: 'Bantuan',
                              showBadge: true,
                              onTap: () {
                                onClose();
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => const BantuanPage(),
                                  ),
                                );
                              },
                            ),
                            ProfileMenuItem(
                              title: 'Pengaturan',
                              onTap: () {
                                onClose();
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) =>
                                        UsersManagerPage(user: user),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileMenuItem extends StatelessWidget {
  const ProfileMenuItem({
    required this.title,
    this.showBadge = false,
    this.trailing,
    this.onTap,
    super.key,
  });

  final String title;
  final bool showBadge;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: 96,
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 27,
                  color: Color(0xFF202124),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (showBadge)
              Container(
                width: 16,
                height: 16,
                margin: const EdgeInsets.only(right: 24),
                decoration: const BoxDecoration(
                  color: Color(0xFFFF1010),
                  shape: BoxShape.circle,
                ),
              ),
            trailing ??
                const Icon(
                  Icons.chevron_right,
                  color: Color(0xFFD8D8D8),
                  size: 34,
                ),
          ],
        ),
      ),
    );
  }
}

class DriverMetric extends StatelessWidget {
  const DriverMetric({
    required this.icon,
    required this.label,
    this.compact = false,
    this.onTap,
    super.key,
  });

  final IconData icon;
  final String label;
  final bool compact;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: const Color(0xFF34BFA3), size: compact ? 28 : 34),
            SizedBox(width: compact ? 6 : 10),
            Text(
              label,
              style: TextStyle(
                fontSize: compact ? 18 : 22,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OrderTabs extends StatelessWidget {
  const OrderTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 86,
      color: const Color(0xFFF0F4F6),
      child: Column(
        children: [
          const Expanded(
            child: Center(
              child: Text(
                'Antrean Order',
                style: TextStyle(
                  fontSize: 26,
                  color: LoginPage.orange,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Container(
              width: 180,
              height: 4,
              decoration: BoxDecoration(
                color: LoginPage.accent,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DriverEmptyState extends StatelessWidget {
  const DriverEmptyState({
    required this.isWorking,
    this.isRefreshing = false,
    super.key,
  });

  final bool isWorking;
  final bool isRefreshing;

  @override
  Widget build(BuildContext context) {
    final status = isWorking
        ? 'Sesi kerja sedang aktif'
        : 'Sesi kerja belum aktif';
    final color = isWorking ? const Color(0xFF4B9A64) : const Color(0xFF8C8C8C);

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            28,
            constraints.maxHeight > 560 ? 220 : 92,
            28,
            32,
          ),
          child: Column(
            children: [
              SizedBox(
                width: 280,
                height: 280,
                child: isWorking
                    ? Center(
                        child: RefreshingLoginLogo(isRefreshing: isRefreshing),
                      )
                    : const ScooterIllustration(),
              ),
              const SizedBox(height: 28),
              Text(
                status,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w500,
                  color: color,
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Saat sesi dibuka, sistem akan menampilkan order\n'
                'yang cocok dengan area dan kesiapanmu.\n\n'
                'Periksa kendaraan, baterai, dan tujuan kerja.\n'
                'Tekan tombol di bawah untuk mulai menerima order.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  height: 1.35,
                  color: Color(0xFFB0B0B0),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class RefreshingLoginLogo extends StatefulWidget {
  const RefreshingLoginLogo({required this.isRefreshing, super.key});

  final bool isRefreshing;

  @override
  State<RefreshingLoginLogo> createState() => _RefreshingLoginLogoState();
}

class _RefreshingLoginLogoState extends State<RefreshingLoginLogo>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    );
    if (widget.isRefreshing) controller.repeat();
  }

  @override
  void didUpdateWidget(covariant RefreshingLoginLogo oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isRefreshing && !controller.isAnimating) {
      controller.repeat();
    } else if (!widget.isRefreshing && controller.isAnimating) {
      controller.stop();
      controller.reset();
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: controller,
      child: const SizedBox(width: 240, height: 160, child: FoodBagLogo()),
    );
  }
}

class StartWorkButton extends StatelessWidget {
  const StartWorkButton({
    required this.isWorking,
    required this.onTap,
    super.key,
  });

  final bool isWorking;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    if (isWorking) {
      return const SizedBox.shrink();
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 420;

        return Container(
          color: Colors.white,
          padding: EdgeInsets.fromLTRB(
            isNarrow ? 12 : 24,
            16,
            isNarrow ? 12 : 24,
            16,
          ),
          child: SizedBox(
            height: 88,
            width: double.infinity,
            child: FilledButton(
              onPressed: onTap,
              style: FilledButton.styleFrom(
                backgroundColor: LoginPage.orange,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                padding: EdgeInsets.zero,
              ),
              child: Row(
                children: [
                  Container(
                    width: isNarrow ? 82 : 88,
                    height: 66,
                    margin: const EdgeInsets.only(left: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Icon(
                      Icons.navigation_rounded,
                      color: LoginPage.orange,
                      size: 54,
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.only(right: isNarrow ? 18 : 72),
                        child: Text(
                          'Buka Sesi Kerja',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: isNarrow ? 27 : 30,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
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
}

class ScooterIllustration extends StatelessWidget {
  const ScooterIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: ScooterIllustrationPainter());
  }
}

class ScooterIllustrationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 280;
    canvas.scale(scale);

    final paint = Paint()..isAntiAlias = true;

    paint.color = const Color(0xFFD7EAFE);
    canvas.drawCircle(const Offset(140, 140), 140, paint);

    paint.color = const Color(0xFFF8DC4E);
    canvas.drawCircle(const Offset(144, 38), 25, paint);

    paint.color = const Color(0xFFEEF7FF);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(48, 40, 78, 42),
        const Radius.circular(24),
      ),
      paint,
    );
    canvas.drawCircle(const Offset(84, 47), 24, paint);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(188, 66, 84, 44),
        const Radius.circular(25),
      ),
      paint,
    );
    canvas.drawCircle(const Offset(232, 71), 23, paint);

    paint.color = const Color(0xFF1E3B50);
    canvas.drawOval(const Rect.fromLTWH(46, 202, 188, 58), paint);

    paint.color = const Color(0xFF283D50);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(64, 150, 112, 48),
        const Radius.circular(22),
      ),
      paint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(82, 158, 104, 24),
        const Radius.circular(12),
      ),
      paint,
    );

    paint.color = LoginPage.orange;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(50, 112, 54, 57),
        const Radius.circular(4),
      ),
      paint,
    );

    paint.color = Colors.white;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(61, 131, 25, 30),
        const Radius.circular(2),
      ),
      paint,
    );
    paint.color = LoginPage.orange;
    canvas.drawCircle(const Offset(73, 144), 4, paint);
    paint.strokeWidth = 4;
    paint.strokeCap = StrokeCap.round;
    paint.color = Colors.white;
    canvas.drawLine(const Offset(88, 136), const Offset(88, 158), paint);
    canvas.drawLine(const Offset(92, 136), const Offset(92, 158), paint);

    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 11;
    paint.color = const Color(0xFF283D50);
    canvas.drawCircle(const Offset(100, 219), 25, paint);
    canvas.drawCircle(const Offset(212, 219), 25, paint);
    paint.strokeWidth = 4;
    paint.color = const Color(0xFFB9D9F5);
    canvas.drawCircle(const Offset(100, 219), 16, paint);
    canvas.drawCircle(const Offset(212, 219), 16, paint);

    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 8;
    paint.color = const Color(0xFF1E3B50);
    canvas.drawLine(const Offset(150, 178), const Offset(190, 178), paint);
    canvas.drawLine(const Offset(190, 178), const Offset(212, 219), paint);
    canvas.drawLine(const Offset(196, 174), const Offset(184, 112), paint);
    canvas.drawLine(const Offset(184, 112), const Offset(173, 109), paint);

    paint.style = PaintingStyle.fill;
    paint.color = Colors.white;
    canvas.drawOval(const Rect.fromLTWH(165, 92, 30, 45), paint);
    paint.color = const Color(0xFFF8DC4E);
    canvas.drawPath(
      Path()
        ..moveTo(193, 98)
        ..lineTo(206, 103)
        ..lineTo(193, 107)
        ..close(),
      paint,
    );
    paint.color = const Color(0xFF1E3B50);
    canvas.drawCircle(const Offset(181, 100), 2, paint);

    paint.color = const Color(0xFFF8DC4E);
    canvas.drawOval(const Rect.fromLTWH(36, 109, 16, 9), paint);
    canvas.drawOval(const Rect.fromLTWH(211, 181, 15, 8), paint);
    canvas.drawOval(const Rect.fromLTWH(249, 165, 8, 19), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
