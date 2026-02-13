import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ActionButtons extends StatefulWidget {
  final Function change;
  // Parameter penting untuk fungsi navigasi ke skrin nota
  final VoidCallback? onAddNote; 

  const ActionButtons({
    super.key, 
    required this.change, 
    this.onAddNote,
  });

  @override
  State<ActionButtons> createState() => _ActionButtonsState();
}

class _ActionButtonsState extends State<ActionButtons> {
  bool isFront = true;

  @override
  Widget build(BuildContext context) {
    // Logik tarikh dinamik mengikut waktu sistem (2026)
    DateTime now = DateTime.now();
    String formattedDate = DateFormat('MMM dd/yyyy').format(now).toUpperCase();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        children: [
          // Bahagian Paparan Tarikh (Today Chip)
          Container(
            width: 155.0,
            height: 50.0,
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(25.0),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.wb_sunny_rounded, color: Colors.orangeAccent),
                const SizedBox(width: 10.0),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Today',
                        style: TextStyle(
                          color: Colors.grey, 
                          fontSize: 11,
                          fontWeight: FontWeight.w500
                        ),
                      ),
                      Text(
                        formattedDate,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold, 
                          fontSize: 12
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),

          // BUTANG PENSIL (Add Note) - Sekarang sudah berfungsi
          GestureDetector(
            onTap: widget.onAddNote, 
            child: Container(
              width: 50.0,
              height: 50.0,
              decoration: const BoxDecoration(
                color: Colors.black87,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.mode_edit_outlined,
                color: Colors.white,
              ),
            ),
          ),
          
          const SizedBox(width: 10.0),

          // BUTANG SWITCH (Calendar/Undo)
          GestureDetector(
            onTap: () {
              widget.change();
              setState(() {
                isFront = !isFront;
              });
            },
            child: Container(
              width: 50.0,
              height: 50.0,
              decoration: BoxDecoration(
                color: isFront ? Colors.black87 : Colors.cyan,
                shape: BoxShape.circle,
              ),
              child: Icon(
                isFront ? Icons.calendar_month_rounded : Icons.undo_rounded,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}