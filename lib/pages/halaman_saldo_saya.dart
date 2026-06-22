part of '../main.dart';

class SaldoSayaPage extends StatefulWidget {
  const SaldoSayaPage({super.key});

  @override
  State<SaldoSayaPage> createState() => _SaldoSayaPageState();
}

class _SaldoSayaPageState extends State<SaldoSayaPage> {
  final repository = AppFeaturesRepository();
  final accountNumberController = TextEditingController();
  final accountNameController = TextEditingController();
  final amountController = TextEditingController();
  late Future<List<Map<String, dynamic>>> withdrawalsFuture;
  bool isSubmitting = false;

  final banks = const [
    {'code': 'BCA', 'name': 'BCA'},
    {'code': 'BRI', 'name': 'BRI'},
    {'code': 'BNI', 'name': 'BNI'},
    {'code': 'MANDIRI', 'name': 'Mandiri'},
    {'code': 'CIMB', 'name': 'CIMB Niaga'},
    {'code': 'BTN', 'name': 'BTN'},
    {'code': 'BSI', 'name': 'BSI'},
    {'code': 'PERMATA', 'name': 'Permata Bank'},
    {'code': 'DANAMON', 'name': 'Danamon'},
    {'code': 'OCBC', 'name': 'OCBC'},
  ];

  String selectedBankCode = 'BCA';

  @override
  void initState() {
    super.initState();
    withdrawalsFuture = repository.fetchWithdrawals();
    loadBankPreference();
  }

  @override
  void dispose() {
    accountNumberController.dispose();
    accountNameController.dispose();
    amountController.dispose();
    super.dispose();
  }

  Future<void> loadBankPreference() async {
    final raw = await LocalAppStore.getString(
      LocalAppStore.bankPreferenceKey,
      '',
    );
    if (raw.isEmpty || !mounted) return;
    final data = jsonDecode(raw);
    if (data is! Map) return;

    setState(() {
      selectedBankCode = data['bank_code']?.toString() ?? selectedBankCode;
      accountNumberController.text =
          data['account_number']?.toString() ?? accountNumberController.text;
      accountNameController.text =
          data['account_name']?.toString() ?? accountNameController.text;
    });
  }

  Future<void> submitWithdrawal() async {
    if (isSubmitting) return;

    if (accountNumberController.text.trim().isEmpty ||
        accountNameController.text.trim().isEmpty ||
        amountController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lengkapi data penarikan terlebih dulu.')),
      );
      return;
    }

    final amount = num.tryParse(
      amountController.text.trim().replaceAll('.', '').replaceAll(',', '.'),
    );
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nominal penarikan tidak valid.')),
      );
      return;
    }

    setState(() => isSubmitting = true);
    try {
      await LocalAppStore.setString(
        LocalAppStore.bankPreferenceKey,
        jsonEncode({
          'bank_code': selectedBankCode,
          'account_number': accountNumberController.text.trim(),
          'account_name': accountNameController.text.trim(),
        }),
      );

      final savedToSupabase = await repository.createWithdrawal(
        bankCode: selectedBankCode,
        accountNumber: accountNumberController.text.trim(),
        accountName: accountNameController.text.trim(),
        amount: amount,
      );
      amountController.clear();
      setState(() {
        withdrawalsFuture = repository.fetchWithdrawals();
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            savedToSupabase
                ? 'Pengajuan penarikan ke $selectedBankName berhasil dibuat.'
                : 'Pengajuan tersimpan lokal. Jalankan SQL Supabase agar tersimpan online.',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Gagal mengajukan: $e')));
    } finally {
      if (mounted) setState(() => isSubmitting = false);
    }
  }

  String get selectedBankName {
    return banks.firstWhere(
      (bank) => bank['code'] == selectedBankCode,
    )['name']!;
  }

  @override
  Widget build(BuildContext context) {
    return FeatureListPage(
      title: 'Saldo Saya',
      description: 'Ringkasan saldo, metode penarikan, dan riwayat transaksi.',
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: LoginPage.orange,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Saldo tersedia',
                style: TextStyle(color: Colors.white70, fontSize: 18),
              ),
              SizedBox(height: 8),
              Text(
                'Rp0',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 38,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Penarikan ke Bank',
                style: TextStyle(
                  fontSize: 20,
                  color: Color(0xFF202124),
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Pilih bank tujuan dan isi detail rekening untuk mengajukan penarikan saldo.',
                style: TextStyle(
                  fontSize: 15,
                  height: 1.35,
                  color: Color(0xFF777777),
                ),
              ),
              const SizedBox(height: 18),
              DropdownButtonFormField<String>(
                initialValue: selectedBankCode,
                items: banks
                    .map(
                      (bank) => DropdownMenuItem(
                        value: bank['code'],
                        child: Text(bank['name']!),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => selectedBankCode = value);
                  }
                },
                decoration: const InputDecoration(
                  labelText: 'Bank tujuan',
                  prefixIcon: Icon(Icons.account_balance_outlined),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: accountNumberController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Nomor rekening',
                  prefixIcon: Icon(Icons.credit_card_outlined),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: accountNameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Nama pemilik rekening',
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Nominal penarikan',
                  prefixText: 'Rp ',
                  prefixIcon: Icon(Icons.payments_outlined),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: isSubmitting ? null : submitWithdrawal,
                  icon: const Icon(Icons.send_rounded),
                  label: Text(
                    isSubmitting ? 'Mengajukan...' : 'Ajukan Penarikan',
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: LoginPage.orange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const FeatureInfoCard(
          icon: Icons.account_balance_wallet_outlined,
          title: 'Status saldo',
          subtitle: 'Saldo akan bertambah setelah order selesai dan diproses.',
        ),
        FutureBuilder<List<Map<String, dynamic>>>(
          future: withdrawalsFuture,
          builder: (context, snapshot) {
            final items = snapshot.data ?? [];
            if (items.isEmpty) {
              return const FeatureInfoCard(
                icon: Icons.receipt_long_outlined,
                title: 'Belum ada penarikan',
                subtitle: 'Riwayat penarikan bank akan muncul di sini.',
              );
            }

            return Column(
              children: items
                  .map(
                    (item) => FeatureInfoCard(
                      icon: Icons.account_balance_outlined,
                      title:
                          '${item['bank_code']} - Rp ${item['amount'] ?? '0'}',
                      subtitle:
                          '${item['account_name']} (${item['account_number']}) - ${item['status']}',
                    ),
                  )
                  .toList(),
            );
          },
        ),
      ],
    );
  }
}
