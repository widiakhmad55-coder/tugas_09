import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sesi05/colors.dart';
import 'package:sesi05/pages/main.dart';
import 'package:sesi05/pages/register.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passController = TextEditingController();

  bool _isObscured = true;

  @override
  void dispose() {
    emailController.dispose();
    passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Scaffold(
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
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  'Hi, silakan masuk untuk melanjutkan',
                  style: GoogleFonts.poppins(),
                  textAlign: TextAlign.center,
                ),
                Image.asset(
                  'assets/images/loginrafiki.png',
                  height: 400, // Tentukan tinggi yang sesuai (misal: 180 - 220)
                  fit: BoxFit.contain,
                ),
                SizedBox(height: 12),
                TextFormField(
                  controller: emailController,
                  decoration: InputDecoration(hintText: 'Email'),
                  validator: (value) {
                    if (value?.isEmpty == true) {
                      return 'Email tidak boleh kosong';
                    }

                    return null;
                  },
                  onChanged: (value) {
                    setState(() {});
                  },
                ),
                TextFormField(
                  controller: passController,
                  obscureText: _isObscured,
                  decoration: InputDecoration(
                    hintText: 'Password',
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isObscured ? Icons.visibility : Icons.visibility_off,
                        color: Colors.grey[600],
                      ),
                      onPressed: () {
                        setState(() {
                          _isObscured = !_isObscured;
                        });
                      },
                    ),
                  ),

                  validator: (value) {
                    if (value?.isEmpty == true) {
                      return 'Password tidak boleh kosong';
                    }
                    if (value!.length < 6) {
                      return 'Password minimal harus 6 karakter';
                    }

                    return null;
                  },
                  onChanged: (value) {
                    setState(() {});
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(onPressed: () {}, child: Text('Lupa Password?')),
                  ],
                ),
                ElevatedButton(
                  onPressed:
                      (emailController.text.isEmpty ||
                          passController.text.isEmpty)
                      ? null
                      : () {
                          if (_formKey.currentState?.validate() == true) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => MainPage()),
                            );
                          } //else {
                          //print('tidak berhasil');
                          //}
                        },
                  child: Text('Masuk'),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Belum Punya Akun?'),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => RegPage()),
                        );
                      },
                      child: Text('Daftar'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
