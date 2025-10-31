import 'package:flutter/material.dart';

class EditPage extends StatefulWidget {
  const EditPage({super.key}); 

  @override
  State<EditPage> createState() => _EditPageState();
}

class _EditPageState extends State<EditPage> {
  final TextEditingController _judulController = TextEditingController();
  final TextEditingController _deskripsiController = TextEditingController();
  final TextEditingController _bahanController = TextEditingController();
  final TextEditingController _caraMasakController = TextEditingController();

  String? _itemId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Mengambil argumen (ID item) yang dikirim dari HomePage
    final arguments = ModalRoute.of(context)?.settings.arguments;
    if (arguments != null) {
      _itemId = arguments as String;
      // Di aplikasi nyata, Anda akan menggunakan ID ini untuk memuat data resep
      print('Item ID yang akan diedit: $_itemId');
      
      // (Contoh) Mengisi data dummy berdasarkan ID
      // _judulController.text = 'Resep untuk Item $_itemId';
      // _deskripsiController.text = 'Deskripsi dummy...';
    }
  }

  void _updateData() {
    // Logika untuk 'Ubah' ditempatkan di sini
    // Sesuai permintaan, ini hanya kosongan (hanya print)
    print('Tombol Ubah ditekan');
    print('Judul: ${_judulController.text}');
    print('Deskripsi: ${_deskripsiController.text}');
    
    // Setelah update, kembali ke halaman home
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Resep'),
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
                onPressed: _updateData,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Ubah', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

