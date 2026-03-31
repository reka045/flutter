import 'package:flutter/material.dart';
import 'package:flutter_application_1/DaftarPage.dart';
import 'package:flutter_application_1/LoginPage.dart';

void main() {
  runApp(const MyApp());
}

class WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFB3544F)
      ..style = PaintingStyle.fill;

    final path = Path();

    path.moveTo(0, 0);

    // Diperdalam sedikit
    path.quadraticBezierTo(
      size.width * 0.25,
      size.height * 0.45, // nambah sedikit
      size.width * 0.50,
      size.height * 0.36,
    );

    path.quadraticBezierTo(
      size.width * 0.75,
      size.height * 0.30,
      size.width,
      size.height * 0.42, // nambah sedikit
    );

    path.lineTo(size.width, 0);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Awalpage(),
    );
  }
}

class Awalpage extends StatelessWidget {
  const Awalpage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFFFFFEE0),

        body: Stack(
          children: [
            //  Wave di background
            CustomPaint(
              painter: WavePainter(),
              size: const Size(double.infinity, 230),
            ),

            // 🔥 Konten halaman
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const SizedBox(height: 100),
                  const Text(
                    "Selamat Datang di \nIT SONGS!",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 28,
                    ),
                  ),

                  const SizedBox(height: 300),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => Daftar()),
                 );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(194, 194, 52, 68),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      minimumSize: const Size(double.infinity, 45),
                    ),
                    child: const Text(
                      "Daftar",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => LoginPage()),
                 );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(194, 105, 100, 100),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text(
                      "Login",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}