import 'package:flutter/material.dart';

class TambahPage extends StatefulWidget {
  // Anda akan menggunakan nama 'TambahPage' di rute main.dart
  const TambahPage({super.key});

  @override
  State<TambahPage> createState() => _TambahPageState();
}

class _TambahPageState extends State<TambahPage> {
  final TextEditingController _judulController = TextEditingController();
  final TextEditingController _deskripsiController = TextEditingController();
  final TextEditingController _bahanController = TextEditingController();
  final TextEditingController _caraMasakController = TextEditingController();

  void _saveData() {
    // Logika untuk 'Simpan' ditempatkan di sini
    // Sesuai permintaan, ini hanya kosongan (hanya print)
    print('Tombol Simpan ditekan');
    print('Judul: ${_judulController.text}');
    print('Deskripsi: ${_deskripsiController.text}');
    print('Bahan: ${_bahanController.text}');
    print('Cara Masak: ${_caraMasakController.text}');

    // Setelah simpan, kembali ke halaman home
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Resep'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _judulController,
                decoration: const InputDecoration(
                  labelText: 'Judul',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _deskripsiController,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3, // Teks bisa beberapa baris
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _bahanController,
                decoration: const InputDecoration(
                  labelText: 'Bahan-bahan',
                  border: OutlineInputBorder(),
                ),
                maxLines: 5, // Teks bisa beberapa baris
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _caraMasakController,
                decoration: const InputDecoration(
                  labelText: 'Cara Masak',
                  border: OutlineInputBorder(),
                ),
                maxLines: 8, // Teks bisa beberapa baris
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: _saveData,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Simpan', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

