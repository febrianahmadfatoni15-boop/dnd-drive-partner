part of '../main.dart';

class InsentifPage extends StatelessWidget {
  const InsentifPage({this.user, super.key});

  final DriverUser? user;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFEFEF),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              children: [
                const InsentifHeader(),
                const InsentifSummary(),
                const InsentifTabs(),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 48, 16, 24),
                    children: const [
                      IncentiveProgressCard(
                        title: 'Penghasilan Hari Ini 1',
                        targets: ['1000', '1500', '1900', '2200'],
                        rewards: [
                          'Rp65.000',
                          'Rp85.000',
                          'Rp135.000',
                          'Rp175.000',
                        ],
                      ),
                      SizedBox(height: 24),
                      SpecialMissionCard(),
                      SizedBox(height: 48),
                      IncentiveProgressCard(
                        title: 'Penghasilan Hari Ini 2',
                        targets: ['800', '1200', '1600', '2000'],
                        rewards: [
                          'Rp18.000',
                          'Rp28.000',
                          'Rp40.000',
                          'Rp48.000',
                        ],
                      ),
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

class InsentifHeader extends StatelessWidget {
  const InsentifHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 86,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back, size: 40),
          ),
          const SizedBox(width: 36),
          const Text(
            'Insentif',
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1D1D1D),
            ),
          ),
        ],
      ),
    );
  }
}

class InsentifSummary extends StatelessWidget {
  const InsentifSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(24, 10, 24, 28),
      child: Row(
        children: const [
          CircleAvatar(
            radius: 38,
            backgroundColor: Color(0xFFECECEC),
            child: Icon(Icons.person, size: 48, color: LoginPage.orange),
          ),
          SizedBox(width: 34),
          Expanded(
            child: InsentifMetric(
              icon: Icons.star,
              value: '5.00',
              caption: '8 penilaian',
            ),
          ),
          SizedBox(width: 26),
          Expanded(
            child: InsentifMetric(
              icon: Icons.bar_chart_rounded,
              value: '0.0%',
              caption: '0 pesanan selesai',
            ),
          ),
        ],
      ),
    );
  }
}

class InsentifMetric extends StatelessWidget {
  const InsentifMetric({
    required this.icon,
    required this.value,
    required this.caption,
    super.key,
  });

  final IconData icon;
  final String value;
  final String caption;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: const Color(0xFF2D8BCB), size: 36),
            const SizedBox(width: 12),
            Flexible(
              child: Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1D1D1D),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          caption,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 20, color: Color(0xFFA8A8A8)),
        ),
      ],
    );
  }
}

class InsentifTabs extends StatelessWidget {
  const InsentifTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 86,
      color: Colors.white,
      child: Column(
        children: [
          const Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Center(
                    child: Text('Hari Ini', style: _activeTabStyle),
                  ),
                ),
                Expanded(
                  child: Center(child: Text('Akan Datang', style: _tabStyle)),
                ),
                Expanded(
                  child: Center(child: Text('Yang Lalu', style: _tabStyle)),
                ),
              ],
            ),
          ),
          Row(
            children: [
              Expanded(child: Container(height: 4, color: LoginPage.orange)),
              const Expanded(child: SizedBox(height: 4)),
              const Expanded(child: SizedBox(height: 4)),
            ],
          ),
        ],
      ),
    );
  }

  static const _activeTabStyle = TextStyle(
    fontSize: 27,
    color: LoginPage.orange,
    fontWeight: FontWeight.w500,
  );

  static const _tabStyle = TextStyle(
    fontSize: 27,
    color: Color(0xFF777777),
    fontWeight: FontWeight.w500,
  );
}

class IncentiveProgressCard extends StatelessWidget {
  const IncentiveProgressCard({
    required this.title,
    required this.targets,
    required this.rewards,
    super.key,
  });

  final String title;
  final List<String> targets;
  final List<String> rewards;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 24),
          padding: const EdgeInsets.fromLTRB(24, 58, 24, 28),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF1F78B4), Color(0xFF0B3D6D)],
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x33000000),
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 26,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE4EEF8),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: const Text(
                    'Ayo, mulai bekerja!',
                    style: TextStyle(
                      color: Color(0xFF0B3D6D),
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: targets
                    .map(
                      (target) => Text(
                        target,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const HexagonPoint(),
                  Expanded(
                    child: Container(
                      height: 42,
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAF3FB),
                        borderRadius: BorderRadius.circular(26),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: const [
                          LockMarker(),
                          LockMarker(),
                          LockMarker(),
                          LockMarker(),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    width: 48,
                    height: 48,
                    decoration: const BoxDecoration(
                      color: Color(0xFF0B3D6D),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.chevron_right, color: Colors.white),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: rewards
                    .map(
                      (reward) => Text(
                        reward,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.fromLTRB(34, 18, 34, 18),
          decoration: BoxDecoration(
            color: const Color(0xFF1F78B4),
            borderRadius: BorderRadius.circular(6),
            boxShadow: const [
              BoxShadow(
                color: Color(0x55000000),
                blurRadius: 0,
                offset: Offset(0, -1),
              ),
            ],
          ),
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }
}

class HexagonPoint extends StatelessWidget {
  const HexagonPoint({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      height: 64,
      margin: const EdgeInsets.only(right: 4),
      decoration: const BoxDecoration(
        color: Color(0xFF2D8BCB),
        shape: BoxShape.circle,
      ),
      child: const Center(
        child: Text(
          '0',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}

class LockMarker extends StatelessWidget {
  const LockMarker({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 31,
      height: 31,
      decoration: BoxDecoration(
        color: const Color(0xFF8AB8DF),
        borderRadius: BorderRadius.circular(6),
      ),
      child: const Icon(Icons.lock, color: Colors.white, size: 17),
    );
  }
}

class SpecialMissionCard extends StatelessWidget {
  const SpecialMissionCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 18, 16),
            child: Row(
              children: [
                const Text(
                  'Berakhir dalam',
                  style: TextStyle(
                    color: LoginPage.orange,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 12),
                const CountdownBox(text: '02'),
                const Text(' : ', style: TextStyle(color: LoginPage.orange)),
                const CountdownBox(text: '55'),
                const Text(' : ', style: TextStyle(color: LoginPage.orange)),
                const CountdownBox(text: '30'),
                const Spacer(),
                Icon(
                  Icons.chevron_right,
                  color: Colors.grey.shade300,
                  size: 36,
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'Misi Spesial 15 Kecamatan',
              style: TextStyle(
                fontSize: 30,
                color: Color(0xFF1D1D1D),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'Ayo capai target bonus, poin berlaku untuk semua jenis pesanan, lho! Ingat ya, jumlah nilai bonu...',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 20,
                height: 1.25,
                color: Color(0xFF777777),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: const [
                  Padding(
                    padding: EdgeInsets.fromLTRB(24, 20, 24, 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Poin yang diperoleh dari insentif:',
                            style: TextStyle(
                              fontSize: 22,
                              color: Color(0xFF1D1D1D),
                            ),
                          ),
                        ),
                        Icon(Icons.hexagon, color: Color(0xFF2D8BCB), size: 24),
                        SizedBox(width: 6),
                        Text('0', style: TextStyle(fontSize: 22)),
                      ],
                    ),
                  ),
                  Divider(height: 1),
                  Padding(
                    padding: EdgeInsets.fromLTRB(24, 20, 24, 20),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Selesaikan 1 pesanan untuk memenuhi ketentuan minimal nilai penyelesaian',
                        style: TextStyle(
                          fontSize: 22,
                          color: Color(0xFF0B3D6D),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CountdownBox extends StatelessWidget {
  const CountdownBox({required this.text, super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
      decoration: BoxDecoration(
        color: LoginPage.orange,
        borderRadius: BorderRadius.circular(3),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
