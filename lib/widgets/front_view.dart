import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants.dart';
import '../providers/diary_provider.dart';

class FrontView extends StatelessWidget {
  final int monthIndex;

  const FrontView({
    super.key,
    required this.monthIndex,
  });

  @override
  Widget build(BuildContext context) {
    // 1. Dapatkan data daripada Provider
    final diaryProvider = context.watch<DiaryProvider>();
    final allNotes = diaryProvider.notes;

    // 2. Ambil maklumat bulan
    String monthName = months[monthIndex]!.keys.toList()[0];
    int totalDays = months[monthIndex]!.values.toList()[0];

    // 3. Logik pengiraan nota (JAN, FEB, dsb)
    String searchPattern = monthName.substring(0, 3).toUpperCase();
    int notesCount = allNotes.where((note) {
      return note.date.toUpperCase().contains(searchPattern);
    }).length;

    // 4. Kira progress (0.0 hingga 1.0)
    double progress = totalDays > 0 ? notesCount / totalDays : 0.0;
    if (progress > 1.0) progress = 1.0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      child: Container(
        padding: const EdgeInsets.all(30.0),
        decoration: BoxDecoration(
          // UBAH WARNA PETAK DI SINI
          color: Colors.blue[600], 
          borderRadius: BorderRadius.circular(20.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Nombor Bulan (Warna Putih)
            Text(
              '$monthIndex',
              style: const TextStyle(
                fontSize: 90,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            
            // Nama Bulan (Warna Putih cair)
            Text(
              monthName.toUpperCase(),
              style: const TextStyle(
                fontSize: 24,
                letterSpacing: 6,
                color: Colors.white70,
                fontWeight: FontWeight.w300,
              ),
            ),
            
            const Spacer(),
            
            // Info Progress (Teks Putih)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Progress',
                  style: TextStyle(
                    fontSize: 14, 
                    fontWeight: FontWeight.bold,
                    color: Colors.white
                  ),
                ),
                Text(
                  '$notesCount / $totalDays',
                  style: const TextStyle(
                    fontSize: 14, 
                    fontWeight: FontWeight.bold,
                    color: Colors.white
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            // PROGRESS BAR
            Stack(
              children: [
                // Tapak bar (Putih Transparent)
                Container(
                  height: 14,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                // Bar Biru/Putih yang memanjang
                LayoutBuilder(
                  builder: (context, constraints) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.easeOutCubic,
                      height: 14,
                      // Lebar bar dikira secara dinamik
                      width: constraints.maxWidth * progress,
                      decoration: BoxDecoration(
                        color: Colors.white, // Bar putih solid atas latar biru
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          if (progress > 0)
                            BoxShadow(
                              color: Colors.white.withOpacity(0.5),
                              blurRadius: 6,
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}