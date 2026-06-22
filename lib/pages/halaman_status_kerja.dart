part of '../main.dart';

class StatusKerjaPage extends StatefulWidget {
  const StatusKerjaPage({
    required this.isWorking,
    required this.onWorkChanged,
    super.key,
  });

  final bool isWorking;
  final ValueChanged<bool> onWorkChanged;

  @override
  State<StatusKerjaPage> createState() => _StatusKerjaPageState();
}

class _StatusKerjaPageState extends State<StatusKerjaPage> {
  late bool isWorking = widget.isWorking;

  void updateStatus(bool value) {
    setState(() => isWorking = value);
    widget.onWorkChanged(value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF202124),
        title: const Text('Status Kerja'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isWorking
                            ? 'Sedang aktif menerima pesanan'
                            : 'Status kerja tidak aktif',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Aktifkan status kerja saat siap menerima dan menyelesaikan pesanan.',
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF777777),
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: isWorking,
                  onChanged: updateStatus,
                  activeThumbColor: LoginPage.orange,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const FeatureInfoCard(
            icon: Icons.check_circle_outline,
            title: 'Pastikan sebelum mulai',
            subtitle:
                'Gunakan atribut resmi, pantau pesanan masuk, dan jangan abaikan order yang sudah diterima.',
          ),
        ],
      ),
    );
  }
}
