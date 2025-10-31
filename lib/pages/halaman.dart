  import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Data dummy untuk ditampilkan di grid
  final List<Map<String, String>> _items = [
    {'id': '1', 'imageUrl': 'https://via.placeholder.com/150', 'title': 'Item 1'},
    {'id': '2', 'imageUrl': 'https://via.placeholder.com/150', 'title': 'Item 2'},
    {'id': '3', 'imageUrl': 'https://via.placeholder.com/150', 'title': 'Item 3'},
    {'id': '4', 'imageUrl': 'https://via.placeholder.com/150', 'title': 'Item 4'},
    {'id': '5', 'imageUrl': 'https://via.placeholder.com/150', 'title': 'Item 5'},
    {'id': '6', 'imageUrl': 'https://via.placeholder.com/150', 'title': 'Item 6'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Utama'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 kolom seperti di gambar
            crossAxisSpacing: 8.0,
            mainAxisSpacing: 8.0,
            childAspectRatio: 0.8, // Rasio agar teks tidak terlalu dekat dengan gambar
          ),
          itemCount: _items.length,
          itemBuilder: (context, index) {
            final item = _items[index];
            return GestureDetector(
              onTap: () {
                // Ketika card di-klik, navigasi ke halaman edit.dart
                // Mengirimkan ID item sebagai argumen jika diperlukan
                Navigator.pushNamed(
                  context,
                  '/edit', // Sesuaikan dengan nama rute edit Anda
                  arguments: item['id'], // Mengirim ID item
                );
              },
              child: Card(
                elevation: 4.0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(8.0)),
                        child: Image.network(
                          item['imageUrl']!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          errorBuilder: (context, error, stackTrace) {
                            return const Center(child: Icon(Icons.broken_image, size: 50));
                          },
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        item['title']!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigasi ke halaman tambah.dart
          Navigator.pushNamed(context, '/add'); // Sesuaikan dengan nama rute tambah Anda
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

