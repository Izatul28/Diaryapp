import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import './home_page.dart';
import './providers/diary_provider.dart';
import './services/auth_service.dart'; // Fail yang kita buat tadi

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Menetapkan gaya status bar
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DiaryProvider()..loadNotes()),
      ],
      child: const DiaryApp(),
    ),
  );
}

class DiaryApp extends StatefulWidget {
  const DiaryApp({super.key});

  @override
  State<DiaryApp> createState() => _DiaryAppState();
}

class _DiaryAppState extends State<DiaryApp> {
  bool _isAuthenticated = false;

  @override
  void initState() {
    super.initState();
    // Jalankan pengesahan biometrik sebaik sahaja app dibuka
    _authenticateUser();
  }

  // Fungsi untuk memanggil Biometric
  Future<void> _authenticateUser() async {
    bool success = await AuthService.authenticate();
    if (success) {
      setState(() {
        _isAuthenticated = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Digital Diary 2026',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.cyan),
        scaffoldBackgroundColor: Colors.white,
      ),
      // LOGIK LOCK SCREEN: 
      // Jika belum sah, tunjuk skrin kunci. Jika sudah, masuk HomePage.
      home: _isAuthenticated 
          ? const HomePage() 
          : _buildLockScreen(),
    );
  }

  // UI Skrin Kunci (Lock Screen)
  Widget _buildLockScreen() {
    return Scaffold(
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.lock_person_rounded,
              size: 100,
              color: Colors.cyan,
            ),
            const SizedBox(height: 30),
            const Text(
              "Digital Diary 2026",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Please authenticate to access your diary.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 50),
            ElevatedButton.icon(
              onPressed: _authenticateUser,
              icon: const Icon(Icons.fingerprint),
              label: const Text("Unlock with Biometrics"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.cyan,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}