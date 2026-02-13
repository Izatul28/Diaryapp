import 'dart:math';
import 'package:flutter/material.dart';
import './widgets/search_and_menu.dart';
import './widgets/front_view.dart';
import './widgets/back_view.dart';
import './widgets/action_buttons.dart';
import './write_note.dart'; // Import untuk skrin tulis nota
import './diary_list.dart'; // Import untuk skrin senarai nota

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  bool isFrontView = true;
  
  // Variable untuk menyimpan tahun yang dipilih (Default 2026)
  String selectedYear = '2026'; 

  late AnimationController controller;

  // Fungsi untuk memusingkan kad bulan (Flip Animation)
  switchView() {
    setState(() {
      if (isFrontView) {
        controller.forward();
      } else {
        controller.reverse();
      }
    });
  }

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 300));
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // 1. SEARCH AND MENU
            // Butang carian dan butang menu (tengok nota) ada di sini
            const SearchAndMenu(),
            const SizedBox(height: 30.0),

            // 2. YEAR SELECTOR
            // Dropdown untuk tukar tahun secara dinamik
            DropdownButton<String>(
              value: selectedYear,
              icon: const Icon(Icons.arrow_drop_down),
              underline: Container(), // Hilangkan garis bawah dropdown
              style: const TextStyle(
                fontSize: 22, 
                fontWeight: FontWeight.bold, 
                color: Colors.black
              ),
              items: ['2024', '2025', '2026', '2027']
                  .map((year) => DropdownMenuItem(
                        value: year,
                        child: Text(year),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedYear = value!;
                });
              },
            ),
            const SizedBox(height: 30.0),

            // 3. MONTH CARDS (VIEWPORT)
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 22.0),
                child: PageView.builder(
                  controller: PageController(
                    // Automatik buka bulan semasa (Index mula dari 0)
                    initialPage: DateTime.now().month - 1, 
                    viewportFraction: 0.78,
                  ),
                  scrollDirection: Axis.horizontal,
                  itemCount: 12, // 12 bulan setahun
                  itemBuilder: (_, i) => AnimatedBuilder(
                      animation: controller,
                      builder: (_, child) {
                        // Tentukan paparan depan atau belakang berdasarkan animasi
                        isFrontView = controller.value < 0.5;

                        return Transform(
                          transform: Matrix4.identity()
                            ..setEntry(3, 2, 0.001)
                            ..rotateY(controller.value * pi),
                          alignment: Alignment.center,
                          child: isFrontView
                              ? FrontView(monthIndex: i + 1)
                              : Transform(
                                  transform: Matrix4.rotationY(pi),
                                  alignment: Alignment.center,
                                  child: BackView(
                                    monthIndex: i + 1,
                                  ),
                                ),
                        );
                      }),
                ),
              ),
            ),
            const SizedBox(height: 30.0),

            // 4. ACTION BUTTONS (PENCIL & SWITCH)
            // Di sini butang pensil (Add Note) disambungkan
            ActionButtons(
              change: switchView,
              onAddNote: () {
                // Navigasi ke skrin WriteNoteScreen
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const WriteNoteScreen()),
                ).then((value) {
                  // Jika nota berjaya disimpan, refresh UI
                  if (value == true) {
                    setState(() {});
                  }
                });
              },
            ),
            const SizedBox(height: 75.0),
          ],
        ),
      ),
    );
  }
}