import 'package:flutter/material.dart';
import 'package:flutter_application_1/loginpage.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ForgotPasswordPage(),
    );
  }
}

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8D6),
      body: Center( 
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min, 
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                // ====== JUDUL ======
                const Text(
                  "Lupa Password?",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                // ====== DESKRIPSI ======
                const Text(
                  "Masukkan Email anda untuk mengatur ulang password.",
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 16),

                // ====== INFO BOX ======
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    "Kami telah mengirim surel yang berisi tautan untuk mengatur ulang kata sandi Anda!",
                    textAlign: TextAlign.center,
                  ),
                ),

                const SizedBox(height: 20),

                // ====== INPUT EMAIL ======
                TextField(
                  decoration: InputDecoration(
                    hintText: "Email",
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // ====== BUTTON ======
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFB34B4B),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                       Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => ForgotPasswordPage()
                    )
                    );
                    },
                    child: const Text(
                      "Kirim",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // ====== LINK KEMBALI ======
                TextButton(
                  onPressed: () {
                     Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => LoginPage()
                    )
                    );
                  },
                  child: const Text("< Kembali ke Halaman Login"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
