part of '../main.dart';

class FeatureListPage extends StatelessWidget {
  const FeatureListPage({
    required this.title,
    required this.description,
    required this.children,
    super.key,
  });

  final String title;
  final String description;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF202124),
        title: Text(title),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            description,
            style: const TextStyle(
              fontSize: 17,
              color: Color(0xFF666666),
              height: 1.35,
            ),
          ),
          const SizedBox(height: 18),
          ...children.expand((child) => [child, const SizedBox(height: 14)]),
        ],
      ),
    );
  }
}

class FeatureInfoCard extends StatelessWidget {
  const FeatureInfoCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.showBadge = false,
    super.key,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool showBadge;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFFE4EEF8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: LoginPage.orange, size: 28),
              ),
              if (showBadge)
                const Positioned(
                  top: -2,
                  right: -2,
                  child: CircleAvatar(
                    radius: 6,
                    backgroundColor: Color(0xFFFF1010),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 19,
                    color: Color(0xFF202124),
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.35,
                    color: Color(0xFF777777),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
