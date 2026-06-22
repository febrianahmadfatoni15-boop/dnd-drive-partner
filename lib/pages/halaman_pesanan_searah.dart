part of '../main.dart';

class PesananSearahPage extends StatefulWidget {
  const PesananSearahPage({super.key});

  @override
  State<PesananSearahPage> createState() => _PesananSearahPageState();
}

class _PesananSearahPageState extends State<PesananSearahPage> {
  static const driverLocation = LatLng(-6.200000, 106.816666);
  static const firstPickup = LatLng(-6.206500, 106.824200);
  static const secondPickup = LatLng(-6.214300, 106.831300);

  final destinationController = TextEditingController();
  final repository = AppFeaturesRepository();
  bool isEnabled = false;
  bool onlyFoodOrders = true;
  bool isSaving = false;
  double radiusKm = 4;
  String activeTime = 'Hari ini';
  GoogleMapController? mapController;

  @override
  void dispose() {
    mapController?.dispose();
    destinationController.dispose();
    super.dispose();
  }

  LatLng destinationLocation(String destination) {
    if (destination.isEmpty) return const LatLng(-6.229700, 106.829500);
    final offsetSeed = destination.codeUnits.fold<int>(
      0,
      (sum, code) => sum + code,
    );
    final latOffset = ((offsetSeed % 12) - 6) / 10000;
    final lngOffset = (((offsetSeed ~/ 3) % 12) - 6) / 10000;
    return LatLng(-6.229700 + latOffset, 106.829500 + lngOffset);
  }

  void focusMap() {
    final destination = destinationLocation(destinationController.text.trim());
    mapController?.animateCamera(
      CameraUpdate.newLatLngBounds(
        LatLngBounds(
          southwest: LatLng(
            math.min(driverLocation.latitude, destination.latitude) - 0.015,
            math.min(driverLocation.longitude, destination.longitude) - 0.015,
          ),
          northeast: LatLng(
            math.max(driverLocation.latitude, destination.latitude) + 0.015,
            math.max(driverLocation.longitude, destination.longitude) + 0.015,
          ),
        ),
        42,
      ),
    );
  }

  Future<void> savePreference() async {
    if (isSaving) return;

    final destination = destinationController.text.trim();
    if (isEnabled && destination.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Isi tujuan terlebih dahulu.')),
      );
      return;
    }

    setState(() => isSaving = true);
    bool savedToSupabase = true;
    try {
      if (isEnabled) {
        savedToSupabase = await repository.createOrderHistory(
          merchant: 'Order searah ke $destination',
          route:
              'Radius ${radiusKm.toStringAsFixed(0)} km - $activeTime'
              ' - ${onlyFoodOrders ? 'Utamakan makanan' : 'Semua pesanan'}',
          destination: destination,
          radiusKm: radiusKm,
          activeTime: activeTime,
          earning: 18000,
        );
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isEnabled
                ? savedToSupabase
                      ? 'Pesanan searah aktif dan tersimpan.'
                      : 'Pesanan searah aktif. Data tersimpan lokal karena Supabase belum siap.'
                : 'Pesanan searah dinonaktifkan.',
          ),
        ),
      );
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
    final destination = destinationController.text.trim();

    return Scaffold(
      backgroundColor: const Color(0xFFF2F5F7),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF202124),
        title: const Text('Pesanan Searah'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE4EEF8),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.alt_route,
                        color: LoginPage.orange,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Mode Pesanan Searah',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF202124),
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Prioritaskan pesanan yang mendekati tujuanmu.',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF777777),
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: isEnabled,
                      activeTrackColor: const Color(0xFF2EAF6F),
                      activeThumbColor: Colors.white,
                      onChanged: (value) => setState(() => isEnabled = value),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                TextField(
                  controller: destinationController,
                  enabled: isEnabled,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    labelText: 'Tujuan akhir',
                    hintText: 'Contoh: Stasiun, kampus, rumah',
                    prefixIcon: const Icon(Icons.location_on_outlined),
                    suffixIcon: destination.isEmpty
                        ? null
                        : IconButton(
                            onPressed: () {
                              destinationController.clear();
                              setState(() {});
                            },
                            icon: const Icon(Icons.close),
                          ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          PesananSearahMapCard(
            isEnabled: isEnabled,
            destinationName: destination,
            destination: destinationLocation(destination),
            radiusKm: radiusKm,
            onMapCreated: (controller) {
              mapController = controller;
              Future<void>.delayed(const Duration(milliseconds: 350), focusMap);
            },
            onFocusPressed: focusMap,
          ),
          const SizedBox(height: 14),
          PesananSearahSection(
            title: 'Jangkauan Rute',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.route, color: LoginPage.orange),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Maksimal ${radiusKm.toStringAsFixed(0)} km dari rute',
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                Slider(
                  min: 1,
                  max: 10,
                  divisions: 9,
                  value: radiusKm,
                  activeColor: LoginPage.orange,
                  label: '${radiusKm.toStringAsFixed(0)} km',
                  onChanged: isEnabled
                      ? (value) {
                          setState(() => radiusKm = value);
                          focusMap();
                        }
                      : null,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          PesananSearahSection(
            title: 'Pengaturan Pesanan',
            child: Column(
              children: [
                SwitchListTile(
                  value: onlyFoodOrders,
                  activeTrackColor: const Color(0xFF2EAF6F),
                  title: const Text(
                    'Utamakan pesanan makanan',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: const Text(
                    'Pesanan lain tetap bisa muncul jika rutenya cocok.',
                  ),
                  onChanged: isEnabled
                      ? (value) => setState(() => onlyFoodOrders = value)
                      : null,
                ),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
                  child: DropdownButtonFormField<String>(
                    initialValue: activeTime,
                    decoration: InputDecoration(
                      labelText: 'Aktif sampai',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'Hari ini',
                        child: Text('Hari ini'),
                      ),
                      DropdownMenuItem(
                        value: '1 jam ke depan',
                        child: Text('1 jam ke depan'),
                      ),
                      DropdownMenuItem(
                        value: 'Sampai dinonaktifkan',
                        child: Text('Sampai dinonaktifkan'),
                      ),
                    ],
                    onChanged: isEnabled
                        ? (value) {
                            if (value != null) {
                              setState(() => activeTime = value);
                            }
                          }
                        : null,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          PesananSearahSection(
            title: 'Rekomendasi Saat Ini',
            child: isEnabled && destination.isNotEmpty
                ? Column(
                    children: const [
                      RekomendasiPesananTile(
                        merchant: 'Ayam Geprek Sultan',
                        route: 'Pickup 1.2 km - searah menuju tujuan',
                        price: 'Rp18.000',
                      ),
                      Divider(height: 1),
                      RekomendasiPesananTile(
                        merchant: 'Kopi Jalan Raya',
                        route: 'Pickup 2.4 km - beda rute 0.8 km',
                        price: 'Rp14.500',
                      ),
                    ],
                  )
                : const Padding(
                    padding: EdgeInsets.all(18),
                    child: Text(
                      'Aktifkan mode dan isi tujuan untuk melihat rekomendasi pesanan searah.',
                      style: TextStyle(
                        fontSize: 15,
                        color: Color(0xFF777777),
                        height: 1.35,
                      ),
                    ),
                  ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 58,
            child: FilledButton(
              onPressed: isSaving ? null : savePreference,
              style: FilledButton.styleFrom(
                backgroundColor: LoginPage.orange,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              child: Text(
                isSaving
                    ? 'Menyimpan...'
                    : isEnabled
                    ? 'Simpan Pengaturan'
                    : 'Nonaktifkan Pesanan Searah',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PesananSearahMapCard extends StatelessWidget {
  const PesananSearahMapCard({
    required this.isEnabled,
    required this.destinationName,
    required this.destination,
    required this.radiusKm,
    required this.onMapCreated,
    required this.onFocusPressed,
    super.key,
  });

  final bool isEnabled;
  final String destinationName;
  final LatLng destination;
  final double radiusKm;
  final ValueChanged<GoogleMapController> onMapCreated;
  final VoidCallback onFocusPressed;

  static const driverLocation = _PesananSearahPageState.driverLocation;
  static const firstPickup = _PesananSearahPageState.firstPickup;
  static const secondPickup = _PesananSearahPageState.secondPickup;

  @override
  Widget build(BuildContext context) {
    final markers = <Marker>{
      const Marker(
        markerId: MarkerId('driver'),
        position: driverLocation,
        infoWindow: InfoWindow(title: 'Lokasi Driver'),
      ),
      Marker(
        markerId: const MarkerId('destination'),
        position: destination,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
        infoWindow: InfoWindow(
          title: destinationName.isEmpty ? 'Tujuan akhir' : destinationName,
        ),
      ),
      Marker(
        markerId: const MarkerId('pickup_1'),
        position: firstPickup,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange),
        infoWindow: const InfoWindow(title: 'Ayam Geprek Sultan'),
      ),
      Marker(
        markerId: const MarkerId('pickup_2'),
        position: secondPickup,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueYellow),
        infoWindow: const InfoWindow(title: 'Kopi Jalan Raya'),
      ),
    };

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Peta Rute Searah',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF202124),
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Fokus rute',
                onPressed: onFocusPressed,
                icon: const Icon(Icons.my_location, color: LoginPage.orange),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              height: 260,
              child: GoogleMap(
                initialCameraPosition: const CameraPosition(
                  target: driverLocation,
                  zoom: 13,
                ),
                onMapCreated: onMapCreated,
                markers: markers,
                polylines: {
                  Polyline(
                    polylineId: const PolylineId('route'),
                    points: [
                      driverLocation,
                      firstPickup,
                      secondPickup,
                      destination,
                    ],
                    width: 5,
                    color: isEnabled
                        ? LoginPage.orange
                        : const Color(0xFF9E9E9E),
                  ),
                },
                circles: {
                  Circle(
                    circleId: const CircleId('radius'),
                    center: driverLocation,
                    radius: radiusKm * 1000,
                    fillColor: LoginPage.orange.withValues(alpha: 0.08),
                    strokeColor: LoginPage.orange.withValues(alpha: 0.45),
                    strokeWidth: 2,
                  ),
                },
                myLocationButtonEnabled: false,
                zoomControlsEnabled: false,
                compassEnabled: true,
                mapToolbarEnabled: true,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            isEnabled
                ? 'Marker biru adalah tujuan, marker oranye adalah pickup rekomendasi.'
                : 'Aktifkan mode pesanan searah agar peta menjadi acuan rute.',
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF777777),
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}

class PesananSearahSection extends StatelessWidget {
  const PesananSearahSection({
    required this.title,
    required this.child,
    super.key,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 10),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: Color(0xFF202124),
              ),
            ),
          ),
          child,
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

class RekomendasiPesananTile extends StatelessWidget {
  const RekomendasiPesananTile({
    required this.merchant,
    required this.route,
    required this.price,
    super.key,
  });

  final String merchant;
  final String route;
  final String price;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(
        backgroundColor: Color(0xFFE4EEF8),
        foregroundColor: LoginPage.orange,
        child: Icon(Icons.restaurant),
      ),
      title: Text(
        merchant,
        style: const TextStyle(fontWeight: FontWeight.w900),
      ),
      subtitle: Text(route),
      trailing: Text(
        price,
        style: const TextStyle(
          fontWeight: FontWeight.w900,
          color: LoginPage.orange,
        ),
      ),
    );
  }
}
