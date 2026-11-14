import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sesi05/colors.dart';

class RegPage extends StatefulWidget {
  const new({super.key});

  @override
  State<RegPage> createState() => _RegPageState();
}

bool _isAgreed = false;

class _RegPageState extends State<RegPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Daftar',
          style: GoogleFonts.poppins(
            color: AppColors.primary,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 12,
            children: [
              Text(
                'Selamat Datang',
                style: GoogleFonts.poppins(
                  color: AppColors.primary,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              Text(
                'Hi, buat akun baru',
                style: GoogleFonts.poppins(),
                textAlign: TextAlign.center,
              ),
              Image.asset(
                'assets/images/Signup.png',
                height: 400, // Tentukan tinggi yang sesuai (misal: 180 - 220)
                fit: BoxFit.contain,
              ),
              SizedBox(height: 12),
              TextFormField(decoration: InputDecoration(hintText: 'Name')),
              TextFormField(decoration: InputDecoration(hintText: 'Email')),
              TextFormField(decoration: InputDecoration(hintText: 'Password')),

              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Checkbox(
                    value: _isAgreed,
                    onChanged: (value) {},
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(4),
                    ),
                  ),
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        text: 'Dengan menekan daftar anda setuju dengan',
                        style: GoogleFonts.poppins(),
                        children: [
                          TextSpan(
                            text: ' Syarat dan Kebijakan',
                            style: GoogleFonts.poppins(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(text: ' kami', style: GoogleFonts.poppins()),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16), // Jarak tambahan
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Daftar',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Sudah Punya Akun?'),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text('Masuk'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
