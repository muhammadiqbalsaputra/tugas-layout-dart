import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false, 
      ),
      // Memberi warna latar belakang agar Card terlihat kontras
      backgroundColor: Colors.grey[100], 
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Container( // Dibungkus dengan Container untuk membatasi lebar
            constraints: BoxConstraints(maxWidth: 400), // Atur lebar maksimum
            child: SingleChildScrollView(
              child: Card(
                elevation: 8.0, // Memberi efek bayangan
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0), // Padding di dalam card
                  child: Column(
                    mainAxisSize: MainAxisSize.min, // Membuat Column seukuran kontennya
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Judul di dalam Card
                      Text(
                        'Masuk',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 40),
                      TextField(
                        controller: _emailController,
                        decoration: InputDecoration(
                          labelText: 'Email',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.emailAddress,
                      ),
                      SizedBox(height: 15),
                      TextField(
                        controller: _passwordController,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          border: OutlineInputBorder(),
                        ),
                        obscureText: true,
                      ),
                      SizedBox(height: 10), // Spasi setelah password

                      // --- Tombol "Belum Punya Akun" ---
                      TextButton(
                        onPressed: () {
                          // Navigasi ke halaman register
                          Navigator.pushNamed(context, '/register');
                        },
                        child: Text('Belum punya akun? Daftar di sini'),
                      ),
                      // ---------------------------------

                      SizedBox(height: 20), // Spasi sebelum tombol Masuk
                      
                      // Tombol Masuk
                      ElevatedButton(
                        onPressed: (){
                          Navigator.pushNamed(context, '/');
                        },
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text('Masuk', style: TextStyle(fontSize: 16)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

