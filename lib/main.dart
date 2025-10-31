import 'package:flutter/material.dart';
import './pages/login.dart';
import './pages/register.dart';
import './pages/halaman.dart';
import './pages/tambah.dart';
import './pages/edit.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // Memulai aplikasi dari halaman login
      initialRoute: '/login',
      // Mendefinisikan semua rute (halaman) dalam aplikasi
      routes: {
        '/': (context) => HomePage(), 
        '/login': (context) => LoginPage(),
        '/register': (context) => RegisterPage(),
        '/add': (context) => TambahPage(),
        '/edit': (context) => EditPage(), 
      },
    );
  }
}
