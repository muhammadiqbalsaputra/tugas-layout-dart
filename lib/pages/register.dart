import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false, // Menghilangkan tombol kembali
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
                      // Judul di dalam Card, sesuai kode yang Anda berikan
                      Text(
                        'Pendaftaran',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 40), // Mengurangi Sizedbox dari 50
                      TextField(
                        decoration: InputDecoration(
                          labelText: 'Nama',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      SizedBox(height: 15),
                      TextField(
                        decoration: InputDecoration(
                          labelText: 'Email',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.emailAddress,
                      ),
                      SizedBox(height: 15),
                      TextField(
                        decoration: InputDecoration(
                          labelText: 'Password',
                          border: OutlineInputBorder(),
                        ),
                        obscureText: true,
                      ),
                      SizedBox(height: 10), // Spasi setelah password

                      // --- Tombol "Sudah Punya Akun" dipindah ke sini ---
                      // Diubah menjadi TextButton agar lebih pas sebagai link
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/login'); 
                        },
                        child: Text('Sudah punya akun? Masuk di sini'),
                      ),
                      // --------------------------------------------------

                      SizedBox(height: 20), // Spasi sebelum tombol Daftar
                      
                      // Tombol Daftar
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/');
                        },
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text('Daftar', style: TextStyle(fontSize: 16)),
                      ),
                      
                      // Tombol "Klik Di Sini Apabila SUdah Login" yang lama dihapus dari sini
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
