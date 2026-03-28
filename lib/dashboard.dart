import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Simulyatsiya uchun ma'lumotlar
  int bpm = 75;
  int systolic = 120;
  int diastolic = 80;
  double healthStatus = 0.92; // 92% (Sog'liq holati indikatori)
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    // Demo vaqtida raqamlar "o'ynab" turishi uchun timer
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (mounted) {
        setState(() {
          bpm = 70 + Random().nextInt(15);
          systolic = 115 + Random().nextInt(10);
          diastolic = 75 + Random().nextInt(10);
        });
      }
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
      backgroundColor: const Color(0xFFF8EDEB),
      appBar: AppBar(
        automaticallyImplyLeading:
            false, // Orqaga qaytish tugmasini olib tashlash
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Row(
          children: [
            Icon(Icons.favorite, color: Color(0xFFE63946)),
            SizedBox(width: 8),
            Text('CardioMind Dashboard',
                style: TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                    fontSize: 18)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline, color: Color(0xFFE63946)),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Xayrli kun, Jasurbek!",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text("Bugungi salomatlik ko'rsatkichlaringiz:",
                style: TextStyle(color: Colors.black54)),
            const SizedBox(height: 25),

            // 1. Asosiy "Health Status" Card (Noutbuk batareyasi analogiyasi)
            _buildHealthStatusCard(),
            const SizedBox(height: 20),

            // 2. Metrikalar (BPM va Qon bosimi)
            Row(
              children: [
                Expanded(
                    child: _buildMetricCard("Yurak urishi", "$bpm", "bpm",
                        Icons.favorite, const Color(0xFFE63946))),
                const SizedBox(width: 15),
                Expanded(
                    child: _buildMetricCard(
                        "Qon bosimi",
                        "$systolic/$diastolic",
                        "mmHg",
                        Icons.speed,
                        const Color(0xFF457B9D))),
              ],
            ),
            const SizedBox(height: 20),

            // 3. Uyqu va Faollik
            Row(
              children: [
                Expanded(
                    child: _buildMetricCard(
                        "Uyqu", "7.5", "soat", Icons.bedtime, Colors.indigo)),
                const SizedBox(width: 15),
                Expanded(
                    child: _buildMetricCard("Qadamlar", "4,250", "ta",
                        Icons.directions_walk, Colors.orange)),
              ],
            ),
            const SizedBox(height: 25),

            // 4. Shifokor bilan tezkor aloqa
            _buildDoctorSection(),
          ],
        ),
      ),
      // SOS Tugmasi
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showSOSDialog(),
        backgroundColor: const Color(0xFFE63946),
        icon: const Icon(Icons.emergency, color: Colors.white),
        label: const Text("SOS",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }

  // Sog'liq holati vidjeti (Batareya ko'rinishida)
  Widget _buildHealthStatusCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15)
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Yurak resursi",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Icon(Icons.bolt, color: Colors.green[400]),
            ],
          ),
          const SizedBox(height: 20),
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                height: 140,
                width: 140,
                child: CircularProgressIndicator(
                  value: healthStatus,
                  strokeWidth: 15,
                  backgroundColor: Colors.grey[200],
                  valueColor: AlwaysStoppedAnimation<Color>(healthStatus > 0.8
                      ? Colors.greenAccent
                      : Colors.orangeAccent),
                ),
              ),
              Column(
                children: [
                  Text("${(healthStatus * 100).toInt()}%",
                      style: const TextStyle(
                          fontSize: 32, fontWeight: FontWeight.bold)),
                  const Text("Stabil",
                      style: TextStyle(
                          color: Colors.green, fontWeight: FontWeight.w600)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            "Yurak urishi ritmi bir maromda. Havotirga o'rin yo'q.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.black54, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCard(
      String title, String value, String unit, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
                color: color.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 12),
          Text(title,
              style: const TextStyle(fontSize: 12, color: Colors.black54)),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(value,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(width: 4),
              Text(unit,
                  style: const TextStyle(fontSize: 10, color: Colors.black45)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDoctorSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF457B9D),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 25,
            backgroundColor: Colors.white24,
            child: Icon(Icons.person, color: Colors.white),
          ),
          const SizedBox(width: 15),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Shaxsiy shifokor",
                    style: TextStyle(color: Colors.white70, fontSize: 12)),
                Text("Dr. Alisher Vohidov",
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16)),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.chat_bubble_outline, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.phone_in_talk, color: Colors.white),
          ),
        ],
      ),
    );
  }

  void _showSOSDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFE63946),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("SOS SIGNAL!",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: const Text(
          "Shifokorga va yaqinlaringizga favqulodda xabar va joylashuvingiz yuborilsinmi?",
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("BEKOR QILISH",
                  style: TextStyle(color: Colors.white70))),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white, foregroundColor: Colors.red),
            child: const Text("YUBORISH"),
          ),
        ],
      ),
    );
  }
}
