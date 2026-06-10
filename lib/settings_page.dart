import 'package:flutter/material.dart';

// Wrap your Figma code inside a clean, formal mobile class blueprint component!
class StudentSettingsPage extends StatelessWidget {
  const StudentSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Standard mobile frame back-arrow navbar bar header setup
      appBar: AppBar(
        title: const Text('Settings Panel'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 390,
            height: 844,
            clipBehavior: Clip.antiAlias,
            decoration: const BoxDecoration(color: Colors.white),
            child: Stack(
              children: [
                Positioned(
                  left: 62,
                  top: 115,
                  child: Container(
                    width: 209,
                    height: 75,
                    decoration: const BoxDecoration(color: Color(0xFFD9D9D9)),
                  ),
                ),
                Positioned(
                  left: 62,
                  top: 240,
                  child: Container(
                    width: 219,
                    height: 65,
                    decoration: const BoxDecoration(color: Color(0xFFD9D9D9)),
                  ),
                ),
                Positioned(
                  left: 62,
                  top: 355,
                  child: Container(
                    width: 222,
                    height: 74,
                    decoration: const BoxDecoration(color: Color(0xFFD9D9D9)),
                  ),
                ),
                Positioned(
                  left: 99,
                  top: 377,
                  child: const Text(
                    'KEEP ME  LOGGED IN\n',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 1.21,
                    ),
                  ),
                ),
                Positioned(
                  left: 62,
                  top: 497,
                  child: Container(
                    width: 262,
                    height: 51,
                    decoration: const BoxDecoration(
                      color: Color(0xFF0088FF) /* Accents-Blue */,
                    ),
                  ),
                ),
                Positioned(
                  left: 129,
                  top: 510,
                  child: GestureDetector(
                    onTap: () {
                      // Click interaction action: exits settings screen instantly back to dashboard panel
                      Navigator.pop(context);
                    },
                    child: const Text(
                      'SAVE CHANGES\n',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700,
                        height: 1.21,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 102,
                  top: 158,
                  child: const Text(
                    'DARK MODE THEME',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 1.21,
                    ),
                  ),
                ),
                Positioned(
                  left: 111,
                  top: 258,
                  child: const Text(
                    'ALLOW  PUSH\nNOTIFICATION\n', // Cleaned up your typo: NITIFICATION -> NOTIFICATION
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 1.21,
                    ),
                  ),
                ),
                Positioned(
                  left: 116,
                  top: 51,
                  child: const Text(
                    'ACCOUNT SETTINGS\n',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 24,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 1.21,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
