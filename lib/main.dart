import 'package:flutter/material.dart';
import 'dashboard.dart';

void main() {
  runApp(const CardioMindApp());
}

class CardioMindApp extends StatelessWidget {
  const CardioMindApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CardioMind',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFFE63946), // Tibbiy qizil/pushti
        scaffoldBackgroundColor: const Color(0xFFF8EDEB), // Yumshoq fon
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE63946),
          primary: const Color(0xFFE63946),
          secondary: const Color(0xFF457B9D),
        ),
        fontFamily: 'Inter',
      ),
      home: const SplashScreen(), // 1-Bosqichdan boshlanadi
    );
  }
}

// ==========================================
// 1-BOSQICH: SPLASH SCREEN (ILOVANI OCHISH)
// ==========================================
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFE63946), Color(0xFFD00000)],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(flex: 2),
            // Logo o'rnida yurak ikonasi va puls animatsiyasi simulyatsiyasi
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.favorite,
                color: Colors.white,
                size: 100,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'CardioMind',
              style: TextStyle(
                color: Colors.white,
                fontSize: 42,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 12),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.0),
              child: Text(
                'Yurak holatini kuzatish va erta ogohlantirish tizimi',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  height: 1.4,
                ),
              ),
            ),
            const Spacer(flex: 2),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFFE63946),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 5,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const LanguageScreen()),
                    );
                  },
                  child: const Text(
                    'Boshlash',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 2-BOSQICH: TIL TANLASH
// ==========================================
class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tilni tanlang / Выберите язык',
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87),
            ),
            const SizedBox(height: 8),
            const Text(
              'Ilovadan foydalanish uchun qulay tilni tanlang',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 40),
            _buildLanguageTile(context, '🇺🇿  O‘zbekcha'),
            const SizedBox(height: 16),
            _buildLanguageTile(context, '🇷🇺  Русский'),
            const SizedBox(height: 16),
            _buildLanguageTile(context, '🇺🇸  English'),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageTile(BuildContext context, String title) {
    return SizedBox(
      width: double.infinity,
      height: 65,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Color(0xFFE63946), width: 1.5),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          backgroundColor: Colors.white,
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AuthMethodScreen()),
          );
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                  fontSize: 18,
                  color: Colors.black87,
                  fontWeight: FontWeight.w600),
            ),
            const Icon(Icons.arrow_forward_ios,
                size: 18, color: Color(0xFFE63946)),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 3-BOSQICH: HISOB YARATISH YOKI KIRISH
// ==========================================
class AuthMethodScreen extends StatelessWidget {
  const AuthMethodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock_person_rounded,
                size: 80, color: Color(0xFFE63946)),
            const SizedBox(height: 24),
            const Text(
              'Xush kelibsiz!',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Profilga kiring yoki yangi hisob yarating',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 50),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE63946),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const RegisterScreen()),
                  );
                },
                child: const Text('Ro‘yxatdan o‘tish',
                    style: TextStyle(fontSize: 18)),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFFE63946)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const LoginScreen()),
                  );
                },
                child: const Text('Kirish',
                    style: TextStyle(fontSize: 18, color: Color(0xFFE63946))),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ro‘yxatdan o‘tish')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            _buildTextField(Icons.person, 'Ismingiz'),
            const SizedBox(height: 16),
            _buildTextField(Icons.phone, 'Telefon raqam',
                keyboardType: TextInputType.phone),
            const SizedBox(height: 16),
            _buildTextField(Icons.lock, 'Parol', isPassword: true),
            const SizedBox(height: 16),
            _buildTextField(Icons.lock_clock_outlined, 'Parolni tasdiqlang',
                isPassword: true),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE63946),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const UserInfoScreen()),
                  );
                },
                child:
                    const Text('Davom etish', style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(IconData icon, String label,
      {bool isPassword = false,
      TextInputType keyboardType = TextInputType.text}) {
    return TextField(
      obscureText: isPassword,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: const Color(0xFFE63946)),
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none),
      ),
    );
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kirish')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            _buildTextField(Icons.phone, 'Telefon raqam',
                keyboardType: TextInputType.phone),
            const SizedBox(height: 16),
            _buildTextField(Icons.lock, 'Parol', isPassword: true),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE63946),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const UserInfoScreen()),
                  );
                },
                child: const Text('Kirish', style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(IconData icon, String label,
      {bool isPassword = false,
      TextInputType keyboardType = TextInputType.text}) {
    return TextField(
      obscureText: isPassword,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: const Color(0xFFE63946)),
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none),
      ),
    );
  }
}

// ==========================================
// 4-BOSQICH: FOYDALANUVCHI MA'LUMOTLARI VA SO'ROVNOMA
// ==========================================
class UserInfoScreen extends StatefulWidget {
  const UserInfoScreen({super.key});

  @override
  State<UserInfoScreen> createState() => _UserInfoScreenState();
}

class _UserInfoScreenState extends State<UserInfoScreen> {
  // Savollar uchun holatlar (checkbox/switch simulyatsiyasi)
  bool hasHeartDisease = false;
  bool hasHighBP = false;
  bool hasDiabetes = false;
  bool hasArrhythmia = false;
  bool takesMedication = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sog‘liq ma’lumotlari')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Asosiy ma’lumotlar',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _buildFormInput('Ism-familiya'),
            const SizedBox(height: 12),
            _buildFormInput('Tug‘ilgan sana (kun.oy.yil)',
                keyboardType: TextInputType.datetime),
            const SizedBox(height: 12),
            _buildFormInput('Jins (Erkak / Ayol)'),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                    child: _buildFormInput('Bo‘yi (sm)',
                        keyboardType: TextInputType.number)),
                const SizedBox(width: 12),
                Expanded(
                    child: _buildFormInput('Vazni (kg)',
                        keyboardType: TextInputType.number)),
              ],
            ),
            const SizedBox(height: 32),
            const Text('Sog‘liq bo‘yicha qisqa savollar',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _buildQuestionTile('Sizda yurak kasalligi bormi?', hasHeartDisease,
                (val) => setState(() => hasHeartDisease = val!)),
            _buildQuestionTile('Qon bosimi balandmi?', hasHighBP,
                (val) => setState(() => hasHighBP = val!)),
            _buildQuestionTile('Diabet bormi?', hasDiabetes,
                (val) => setState(() => hasDiabetes = val!)),
            _buildQuestionTile('Avval aritmiya kuzatilganmi?', hasArrhythmia,
                (val) => setState(() => hasArrhythmia = val!)),
            _buildQuestionTile('Doimiy dori qabul qilasizmi?', takesMedication,
                (val) => setState(() => takesMedication = val!)),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE63946),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ConsentScreen()),
                  );
                },
                child: const Text('Saqlash va davom etish',
                    style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormInput(String label,
      {TextInputType keyboardType = TextInputType.text}) {
    return TextField(
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none),
      ),
    );
  }

  Widget _buildQuestionTile(
      String title, bool value, Function(bool?) onChanged) {
    return CheckboxListTile(
      title: Text(title, style: const TextStyle(fontSize: 16)),
      value: value,
      onChanged: onChanged,
      activeColor: const Color(0xFFE63946),
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: EdgeInsets.zero,
    );
  }
}

// ==========================================
// 5-BOSQICH: ROZILIK VA OGOHLANTIRISH
// ==========================================
class ConsentScreen extends StatefulWidget {
  const ConsentScreen({super.key});

  @override
  State<ConsentScreen> createState() => _ConsentScreenState();
}

class _ConsentScreenState extends State<ConsentScreen> {
  bool isAgreed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Muhim ogohlantirish')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ListView(
                children: [
                  const Icon(Icons.warning_amber_rounded,
                      size: 80, color: Colors.orange),
                  const SizedBox(height: 24),
                  const Text(
                    'Foydalanish shartlari va ogohlantirishlar',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  _buildBulletPoint(Icons.visibility,
                      'Ilova taqiladigan qurilma orqali yurak holatini tun-u kun kuzatib boradi.'),
                  _buildBulletPoint(Icons.local_hospital,
                      'Ilova shifokor o‘rnini bosmaydi, u faqat monitoring vositasidir.'),
                  _buildBulletPoint(Icons.emergency_outlined,
                      'Favqulodda og‘ir holatlarda zudlik bilan tez yordamga murojaat qiling.'),
                  _buildBulletPoint(Icons.security,
                      'Sizning tibbiy ma’lumotlaringiz shifrlangan va xavfsiz holatda saqlanadi.'),
                ],
              ),
            ),
            CheckboxListTile(
              title: const Text('Tushundim va shartlarga roziman',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              value: isAgreed,
              onChanged: (val) => setState(() => isAgreed = val!),
              activeColor: const Color(0xFFE63946),
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      isAgreed ? const Color(0xFFE63946) : Colors.grey,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: isAgreed
                    ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const ConnectDeviceScreen()),
                        );
                      }
                    : null,
                child:
                    const Text('Davom etish', style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBulletPoint(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF457B9D), size: 28),
          const SizedBox(width: 16),
          Expanded(
              child: Text(text,
                  style: const TextStyle(fontSize: 16, height: 1.4))),
        ],
      ),
    );
  }
}

// ==========================================
// 6-BOSQICH: QURILMANI ULASHGA TAYYORLASH
// ==========================================
class ConnectDeviceScreen extends StatefulWidget {
  const ConnectDeviceScreen({super.key});

  @override
  State<ConnectDeviceScreen> createState() => _ConnectDeviceScreenState();
}

class _ConnectDeviceScreenState extends State<ConnectDeviceScreen> {
  bool isSearching = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Qurilmani ulash')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Qurilma va signal animatsiyasi simulyatsiyasi
            Stack(
              alignment: Alignment.center,
              children: [
                if (isSearching)
                  const SizedBox(
                    width: 150,
                    height: 150,
                    child: CircularProgressIndicator(
                      strokeWidth: 4,
                      color: Color(0xFFE63946),
                    ),
                  ),
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          spreadRadius: 2)
                    ],
                  ),
                  child: Icon(
                    Icons.watch_outlined,
                    size: 60,
                    color: isSearching ? const Color(0xFFE63946) : Colors.grey,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
            Text(
              isSearching
                  ? 'Qurilma qidirilmoqda...'
                  : 'Brasletni yoqing va yaqinlashtiring',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text(
              'Telefoningizda Bluetooth va Wi-Fi yoqilganligiga ishonch hosil qiling.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 60),
            if (!isSearching)
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.bluetooth_searching),
                  label: const Text('Qurilmani qidirish',
                      style: TextStyle(fontSize: 18)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE63946),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: () {
                    setState(() {
                      isSearching = true;
                    });
                    // Simulyatsiya: 3 soniyadan keyin topildi deydi
                    Future.delayed(const Duration(seconds: 3), () {
                      if (mounted) {
                        _showDeviceFoundDialog();
                        setState(() {
                          isSearching = false;
                        });
                      }
                    });
                  },
                ),
              ),
            if (isSearching)
              const Text(
                'Iltimos kuting, aloqa o‘rnatilmoqda...',
                style: TextStyle(
                    fontStyle: FontStyle.italic, color: Colors.black54),
              ),
          ],
        ),
      ),
    );
  }

  void _showDeviceFoundDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 30),
            SizedBox(width: 10),
            Text('Qurilma topildi!'),
          ],
        ),
        content: const Text(
          '“CardioMind Band v1.0” brasleti muvaffaqiyatli ulandi. Monitoringni boshlash uchun boshqaruv paneliga o‘ting.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                    builder: (context) => const DashboardScreen()),
                (route) =>
                    false, // Foydalanuvchi orqaga qaytib ro'yxatdan o'tishga o'tolmaydi
              );
            },
            child: const Text('Boshqaruv paneliga o‘tish',
                style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFFE63946),
                    fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
