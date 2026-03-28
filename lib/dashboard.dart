import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const MedicalMonitorPage(),
    const HealthHistoryPage(),
    const PatientProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.monitor_heart_outlined),
              selectedIcon: Icon(Icons.monitor_heart),
              label: "Monitoring"),
          NavigationDestination(
              icon: Icon(Icons.analytics_outlined),
              selectedIcon: Icon(Icons.analytics),
              label: "Tahlillar"),
          NavigationDestination(
              icon: Icon(Icons.person_2_outlined),
              selectedIcon: Icon(Icons.person_2),
              label: "Profil"),
        ],
      ),
    );
  }
}

// ==========================================
// 1. ASOSIY MONITORING (DASHBOARD)
// ==========================================
class MedicalMonitorPage extends StatefulWidget {
  const MedicalMonitorPage({super.key});

  @override
  State<MedicalMonitorPage> createState() => _MedicalMonitorPageState();
}

class _MedicalMonitorPageState extends State<MedicalMonitorPage> {
  int bpm = 72;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 2), (t) {
      if (mounted) setState(() => bpm = 68 + Random().nextInt(10));
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDFDFD),
      appBar: AppBar(
        title: const Text("Salomatlik holati",
            style: TextStyle(fontWeight: FontWeight.w600)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 10),
            _buildLiveStatusHeader(),
            const SizedBox(height: 25),
            _buildMeasurementGrid(),
            const SizedBox(height: 25),
            _buildHealthReminder(),
          ],
        ),
      ),
    );
  }

  Widget _buildLiveStatusHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient:
            LinearGradient(colors: [Colors.red.shade400, Colors.red.shade700]),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
              color: Colors.red.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 8))
        ],
      ),
      child: Column(
        children: [
          const Text("Hozirgi puls",
              style: TextStyle(color: Colors.white70, fontSize: 16)),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text("$bpm",
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 64,
                      fontWeight: FontWeight.bold)),
              const SizedBox(width: 8),
              const Text("BPM",
                  style: TextStyle(color: Colors.white70, fontSize: 20)),
            ],
          ),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
                color: Colors.white24, borderRadius: BorderRadius.circular(20)),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.check_circle, color: Colors.white, size: 16),
                SizedBox(width: 8),
                Text("Holat: Barqaror",
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w500)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildMeasurementGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      childAspectRatio: 1.1,
      children: [
        _medicalStatTile(
            "Qon bosimi", "120/80", "mmHg", Icons.speed, Colors.blue),
        _medicalStatTile(
            "Kislorod", "98%", "SpO2", Icons.bloodtype, Colors.orange),
        _medicalStatTile(
            "Tana harorati", "36.6", "°C", Icons.thermostat, Colors.green),
        _medicalStatTile(
            "Suv miqdori", "1.2", "Litr", Icons.water_drop, Colors.cyan),
      ],
    );
  }

  Widget _medicalStatTile(
      String label, String value, String unit, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.grey.shade100),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const Spacer(),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          Row(
            children: [
              Text(value,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(width: 4),
              Text(unit,
                  style: const TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHealthReminder() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
          color: Colors.blue.shade50, borderRadius: BorderRadius.circular(20)),
      child: const Row(
        children: [
          Icon(Icons.info_outline, color: Colors.blue),
          SizedBox(width: 15),
          Expanded(
              child: Text(
                  "Bugungi dori qabul qilish vaqti: 14:00 da (Asprin 100mg)",
                  style: TextStyle(color: Colors.blue, fontSize: 13))),
        ],
      ),
    );
  }
}

// ==========================================
// 2. PROFIL SAHIFASI (HAQIQIY FOYDALANUVCHI)
// ==========================================
class PatientProfilePage extends StatelessWidget {
  const PatientProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Shaxsiy ma'lumotlar")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
                radius: 50,
                backgroundColor: Color(0xFFE63946),
                child: Icon(Icons.person, size: 50, color: Colors.white)),
            const SizedBox(height: 15),
            const Text("Jasurbek Jo'lanboyev",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Text("ID: CM-99801", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 30),
            _profileItem("Tug'ilgan sana", "12.05.1998", Icons.calendar_month),
            _profileItem("Qon guruhi", "A+ (I)", Icons.favorite),
            _profileItem(
                "Surunkali kasalliklar", "Mavjud emas", Icons.list_alt),
            _profileItem(
                "Dori allergiyasi", "Penitsillin", Icons.warning_amber),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.all(15),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15))),
                child: const Text("Tibbiy kartani ko'rish",
                    style: TextStyle(color: Color(0xFFE63946))),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _profileItem(String title, String val, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey, size: 20),
          const SizedBox(width: 15),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title,
                style: const TextStyle(color: Colors.grey, fontSize: 12)),
            Text(val,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
          ]),
        ],
      ),
    );
  }
}

// ==========================================
// 3. TAHLILLAR / TARIX (CHART SIMULYATSIYASI)
// ==========================================
class HealthHistoryPage extends StatelessWidget {
  const HealthHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tahlillar tarixi")),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: 7,
        separatorBuilder: (c, i) => const Divider(height: 30),
        itemBuilder: (context, index) => Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.show_chart, color: Colors.redAccent),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                        "O'lchov natijasi (${DateTime.now().day - index}-mart)",
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    const Text("O'rtacha puls: 72 bpm | Bosim: 120/80",
                        style: TextStyle(color: Colors.grey, fontSize: 12)),
                  ]),
            ),
            const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
