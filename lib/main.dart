import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'pages/halaman_login.dart';

part 'pages/halaman_login_cepat.dart';
part 'pages/lembar_metode_login_lain.dart';
part 'pages/halaman_daftar.dart';
part 'pages/halaman_login_akun.dart';
part 'pages/komponen_akun.dart';
part 'pages/halaman_kelola_pengguna.dart';
part 'pages/komponen_pengaturan.dart';
part 'pages/halaman_akun_saya.dart';
part 'pages/halaman_data_pengguna.dart';
part 'pages/halaman_profil_saya.dart';
part 'pages/halaman_petunjuk_arah.dart';
part 'pages/halaman_pengaturan_notifikasi.dart';
part 'pages/halaman_pengaturan_sistem.dart';
part 'pages/halaman_bahasa.dart';
part 'pages/halaman_feedback.dart';
part 'pages/halaman_informasi.dart';
part 'pages/halaman_ketentuan_layanan.dart';
part 'pages/komponen_fitur_menu.dart';
part 'pages/halaman_status_kerja.dart';
part 'pages/halaman_pesanan_searah.dart';
part 'pages/halaman_hub.dart';
part 'pages/halaman_notifikasi.dart';
part 'pages/halaman_saldo_saya.dart';
part 'pages/halaman_insentif.dart';
part 'pages/halaman_poin_penalti.dart';
part 'pages/halaman_riwayat_pesanan.dart';
part 'pages/halaman_pujosera.dart';
part 'pages/halaman_ajak_teman_baru.dart';
part 'pages/halaman_akademi_mitra_pengemudi.dart';
part 'pages/halaman_bantuan.dart';
part 'pages/halaman_dashboard_driver.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://mzdsbvyvxiwiohedyrxu.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im16ZHNidnl2eGl3aW9oZWR5cnh1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzg2NjY3MzUsImV4cCI6MjA5NDI0MjczNX0.H3LYKzflQlrPdbrmo38sQy1KFnofWe9EAy3sDwbZgHM',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DND Drive Partner',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF006C67)),
        scaffoldBackgroundColor: const Color(0xFFF6F8FA),
        useMaterial3: true,
      ),
      home: const LoginPage(),
      routes: {
        QuickLoginPage.routeName: (_) => const QuickLoginPage(),
        AccountLoginPage.routeName: (_) => const AccountLoginPage(),
        RegisterPage.routeName: (_) => const RegisterPage(),
      },
    );
  }
}

class DriverUser {
  const DriverUser({
    this.id,
    required this.name,
    required this.email,
    this.password,
    this.phone,
    this.role = 'driver',
    this.address,
    this.ktpImagePath,
    this.simImagePath,
    this.stnkImagePath,
    this.npwpNumber,
    this.profileImageData,
  });

  final String? id;
  final String name;
  final String email;
  final String? password;
  final String? phone;
  final String role;
  final String? address;
  final String? ktpImagePath;
  final String? simImagePath;
  final String? stnkImagePath;
  final String? npwpNumber;
  final String? profileImageData;

  factory DriverUser.fromMap(Map<String, dynamic> map) {
    return DriverUser(
      id: map['id']?.toString(),
      name: map['name']?.toString() ?? '',
      email: map['email']?.toString() ?? '',
      password: map['password']?.toString(),
      phone: map['phone']?.toString(),
      role: map['role']?.toString() ?? 'driver',
      address: map['address']?.toString(),
      ktpImagePath: map['ktp_image_path']?.toString(),
      simImagePath: map['sim_image_path']?.toString(),
      stnkImagePath: map['stnk_image_path']?.toString(),
      npwpNumber: map['npwp_number']?.toString(),
      profileImageData: map['profile_image_data']?.toString(),
    );
  }

  Map<String, dynamic> toInsert({bool includeDocuments = true}) {
    final data = {
      'name': name,
      'email': email,
      'phone': phone,
      'role': role,
      'address': address,
    };
    if (includeDocuments) {
      data.addAll({
        'ktp_image_path': ktpImagePath,
        'sim_image_path': simImagePath,
        'stnk_image_path': stnkImagePath,
        'npwp_number': npwpNumber,
        'profile_image_data': profileImageData,
      });
    }
    if (password != null && password!.isNotEmpty) {
      data['password'] = password;
    }
    return data;
  }

  DriverUser copyWith({
    String? id,
    String? name,
    String? email,
    String? password,
    String? phone,
    String? role,
    String? address,
    String? ktpImagePath,
    String? simImagePath,
    String? stnkImagePath,
    String? npwpNumber,
    String? profileImageData,
  }) {
    return DriverUser(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      address: address ?? this.address,
      ktpImagePath: ktpImagePath ?? this.ktpImagePath,
      simImagePath: simImagePath ?? this.simImagePath,
      stnkImagePath: stnkImagePath ?? this.stnkImagePath,
      npwpNumber: npwpNumber ?? this.npwpNumber,
      profileImageData: profileImageData ?? this.profileImageData,
    );
  }
}

class UsersRepository {
  UsersRepository({SupabaseClient? client}) : _client = client;

  static const baseUserSelect =
      'id, name, email, password, phone, role, address, created_at';
  static const userSelectWithDocuments =
      'id, name, email, password, phone, role, address, ktp_image_path, sim_image_path, stnk_image_path, npwp_number, profile_image_data, created_at';
  static const baseSavedUserSelect = 'id, name, email, phone, role, address';
  static const savedUserSelectWithDocuments =
      'id, name, email, phone, role, address, ktp_image_path, sim_image_path, stnk_image_path, npwp_number, profile_image_data';

  final SupabaseClient? _client;

  SupabaseClient get client => _client ?? Supabase.instance.client;

  Future<List<DriverUser>> fetchUsers() async {
    final data = await _selectUsers(userSelectWithDocuments);
    return List<Map<String, dynamic>>.from(
      data,
    ).map(DriverUser.fromMap).toList();
  }

  Future<List<dynamic>> _selectUsers(String columns) async {
    try {
      return await client
          .from('users')
          .select(columns)
          .order('created_at', ascending: true);
    } on PostgrestException catch (e) {
      if (!_isMissingColumnError(e)) rethrow;
      return client
          .from('users')
          .select(baseUserSelect)
          .order('created_at', ascending: true);
    }
  }

  Future<DriverUser> createUser(DriverUser user) async {
    final data = await _saveUser(
      () => client
          .from('users')
          .insert(user.toInsert())
          .select(savedUserSelectWithDocuments)
          .single(),
      () => client
          .from('users')
          .insert(user.toInsert(includeDocuments: false))
          .select(baseSavedUserSelect)
          .single(),
    );
    return DriverUser.fromMap(Map<String, dynamic>.from(data));
  }

  Future<DriverUser> updateUser(DriverUser user) async {
    if (user.id == null) {
      throw StateError('User ID kosong');
    }

    final data = await _saveUser(
      () => client
          .from('users')
          .update(user.toInsert())
          .eq('id', user.id!)
          .select(savedUserSelectWithDocuments)
          .single(),
      () => client
          .from('users')
          .update(user.toInsert(includeDocuments: false))
          .eq('id', user.id!)
          .select(baseSavedUserSelect)
          .single(),
    );
    return DriverUser.fromMap(Map<String, dynamic>.from(data));
  }

  Future<dynamic> _saveUser(
    Future<dynamic> Function() saveWithDocuments,
    Future<dynamic> Function() saveWithoutDocuments,
  ) async {
    try {
      return await saveWithDocuments();
    } on PostgrestException catch (e) {
      if (!_isMissingColumnError(e)) rethrow;
      return saveWithoutDocuments();
    }
  }

  bool _isMissingColumnError(PostgrestException error) {
    return error.code == '42703' || error.code == 'PGRST204';
  }

  Future<void> deleteUser(String id) async {
    await client.from('users').delete().eq('id', id);
  }
}

class LocalAppStore {
  static const feedbackKey = 'feedback_messages';
  static const withdrawalsKey = 'withdrawal_requests';
  static const bankPreferenceKey = 'bank_preference';
  static const notificationsKey = 'notifications';
  static const orderHistoryKey = 'order_history';
  static const referralCountKey = 'referral_invite_count';
  static const quickLoginKey = 'quick_login_enabled';
  static const biometricKey = 'biometric_enabled';
  static const notificationOrdersKey = 'notification_orders';
  static const notificationPromoKey = 'notification_promo';
  static const notificationSystemKey = 'notification_system';
  static const languageKey = 'selected_language';

  static Future<List<Map<String, dynamic>>> loadList(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(key);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw);
    if (decoded is! List) return [];
    return decoded
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
  }

  static Future<void> saveList(
    String key,
    List<Map<String, dynamic>> value,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, jsonEncode(value));
  }

  static Future<void> addItem(String key, Map<String, dynamic> value) async {
    final items = await loadList(key);
    items.insert(0, value);
    await saveList(key, items);
  }

  static Future<bool> getBool(String key, bool fallback) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(key) ?? fallback;
  }

  static Future<void> setBool(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, value);
  }

  static Future<int> getInt(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(key) ?? 0;
  }

  static Future<int> incrementInt(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final next = (prefs.getInt(key) ?? 0) + 1;
    await prefs.setInt(key, next);
    return next;
  }

  static Future<String> getString(String key, String fallback) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key) ?? fallback;
  }

  static Future<void> setString(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }
}

class AppFeaturesRepository {
  AppFeaturesRepository({SupabaseClient? client}) : _client = client;

  final SupabaseClient? _client;

  SupabaseClient get client => _client ?? Supabase.instance.client;

  Future<List<Map<String, dynamic>>> fetchWithdrawals() async {
    try {
      final data = await client
          .from('withdrawal_requests')
          .select(
            'id, bank_code, account_number, account_name, amount, status, created_at',
          )
          .order('created_at', ascending: false);
      return List<Map<String, dynamic>>.from(data);
    } catch (_) {
      return LocalAppStore.loadList(LocalAppStore.withdrawalsKey);
    }
  }

  Future<bool> createWithdrawal({
    required String bankCode,
    required String accountNumber,
    required String accountName,
    required num amount,
    String? userId,
  }) async {
    final withdrawal = {
      'user_id': userId,
      'bank_code': bankCode,
      'account_number': accountNumber,
      'account_name': accountName,
      'amount': amount,
      'status': 'submitted',
      'created_at': DateTime.now().toIso8601String(),
    };

    try {
      await client.from('withdrawal_requests').insert(withdrawal);
      return true;
    } catch (_) {
      await LocalAppStore.addItem(LocalAppStore.withdrawalsKey, withdrawal);
      return false;
    }
  }

  Future<List<Map<String, dynamic>>> fetchFeedback() async {
    final data = await client
        .from('feedback_messages')
        .select('id, message, status, created_at')
        .order('created_at', ascending: false);
    return List<Map<String, dynamic>>.from(data);
  }

  Future<void> createFeedback(String message, {String? userId}) async {
    await client.from('feedback_messages').insert({
      'user_id': userId,
      'message': message,
      'status': 'sent',
    });
  }

  Future<List<Map<String, dynamic>>> fetchNotifications() async {
    final data = await client
        .from('notifications')
        .select('id, title, message, is_read, created_at')
        .order('created_at', ascending: false);
    final items = List<Map<String, dynamic>>.from(data);
    if (items.isNotEmpty) return items;

    await seedDefaultNotifications();
    final seeded = await client
        .from('notifications')
        .select('id, title, message, is_read, created_at')
        .order('created_at', ascending: false);
    return List<Map<String, dynamic>>.from(seeded);
  }

  Future<void> seedDefaultNotifications() async {
    await client.from('notifications').insert([
      {
        'title': 'Sesi kerja siap dibuka',
        'message': 'Buka sesi kerja untuk mulai menerima antrean order.',
        'is_read': false,
      },
      {
        'title': 'Pembaruan operasional',
        'message': 'Pastikan data akun dan rekening penarikan sudah benar.',
        'is_read': false,
      },
    ]);
  }

  Future<void> markAllNotificationsRead() async {
    await client
        .from('notifications')
        .update({'is_read': true})
        .eq('is_read', false);
  }

  Future<List<Map<String, dynamic>>> fetchOrderHistory() async {
    try {
      final data = await client
          .from('order_history')
          .select(
            'id, merchant, route, destination, radius_km, active_time, earning, status, created_at',
          )
          .order('created_at', ascending: false);
      return List<Map<String, dynamic>>.from(data);
    } catch (_) {
      return LocalAppStore.loadList(LocalAppStore.orderHistoryKey);
    }
  }

  Future<bool> createOrderHistory({
    required String merchant,
    required String route,
    required String destination,
    required num radiusKm,
    required String activeTime,
    required num earning,
    String? userId,
  }) async {
    final order = {
      'user_id': userId,
      'merchant': merchant,
      'route': route,
      'destination': destination,
      'radius_km': radiusKm,
      'active_time': activeTime,
      'earning': earning,
      'status': 'completed',
      'created_at': DateTime.now().toIso8601String(),
    };

    try {
      await client.from('order_history').insert(order);
      return true;
    } catch (_) {
      await LocalAppStore.addItem(LocalAppStore.orderHistoryKey, order);
      return false;
    }
  }

  Future<int> fetchReferralCount() async {
    final data = await client.from('referral_invites').select('id');
    return List<Map<String, dynamic>>.from(data).length;
  }

  Future<int> createReferralInvite({
    required String referralCode,
    String? userId,
  }) async {
    await client.from('referral_invites').insert({
      'inviter_user_id': userId,
      'referral_code': referralCode,
      'status': 'shared',
    });
    return fetchReferralCount();
  }
}

String displayName(DriverUser? user, {bool short = false}) {
  final raw = user?.name.trim();
  final name = raw == null || raw.isEmpty ? 'FEBRIAN AHMAD FATONI' : raw;
  final upper = name.toUpperCase();
  if (!short) return upper;
  return upper.length > 10 ? '${upper.substring(0, 10)}...' : upper;
}
