import 'package:flutter/material.dart';
import '../constants.dart';
import '../write_note.dart'; // Import ini supaya boleh buka skrin tulis nota

class BackView extends StatelessWidget {
  final int monthIndex;
  
  const BackView({
    Key? key,
    required this.monthIndex,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Dapatkan tahun semasa (cth: 2026)
    int currentYear = DateTime.now().year;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      child: Container(
        padding: const EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.0),
          boxShadow: const [
            BoxShadow(color: Colors.black26, blurRadius: 8.0),
          ],
        ),
        child: Column(
          children: [
            // Nombor Bulan (Besar)
            Text(
              '$monthIndex',
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5.0),
            
            // Nama Bulan (JAN, FEB, dsb)
            Text(
              months[monthIndex]!.keys.toList()[0],
              style: const TextStyle(
                fontSize: 32,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 20.0),

            // GRID TARIKH
            Expanded(
              child: GridView.builder(
                itemCount: months[monthIndex]!.values.toList()[0],
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  childAspectRatio: 1 / 1,
                  crossAxisSpacing: 8.0,
                  mainAxisSpacing: 8.0,
                ),
                itemBuilder: (_, i) {
                  int day = i + 1;
                  String cDay = day < 10 ? '0$day' : '$day';
                  String cMonth = monthIndex < 10 ? '0$monthIndex' : '$monthIndex';
                  
                  // Logik tarikh dinamik mengikut tahun pilihan/semasa
                  DateTime date = DateTime.parse('$currentYear-$cMonth-$cDay');

                  return GestureDetector(
                    onTap: () {
                      // PEMBETULAN: Fungsi bila tarikh ditekan
                      print("Open Note For: $day/$monthIndex/$currentYear");
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const WriteNoteScreen(),
                        ),
                      );
                    },
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        // Optional: Tambah kesan warna sikit bila hari ini
                        color: (day == DateTime.now().day && monthIndex == DateTime.now().month) 
                               ? Colors.cyan.withOpacity(0.1) 
                               : Colors.transparent,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '$day',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: date.weekday == DateTime.sunday
                              ? Colors.red    // Ahad warna merah
                              : date.weekday == DateTime.saturday
                                  ? Colors.blue // Sabtu warna biru
                                  : Colors.black,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            
            // Nota kaki
            const Padding(
              padding: EdgeInsets.only(top: 10),
              child: Text(
                'Select a date to write',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}