import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: UjiKoneksiPage(),
    );
  }
}

class UjiKoneksiPage extends StatefulWidget {
  const UjiKoneksiPage({super.key});

  @override
  State<UjiKoneksiPage> createState() => _UjiKoneksiPageState();
}

class _UjiKoneksiPageState extends State<UjiKoneksiPage> {
  @override
  void initState() {
    super.initState();
    ujiKoneksiServer();
  }

  void ujiKoneksiServer() async {
    var urlEndpoint = Uri.parse('https://reqres.in/api/users/99999');

    try {
      var responSistem = await http.get(urlEndpoint);

      if (responSistem.statusCode == 200) {
        print('MANTAP! Aplikasi sukses terhubung ke server internet.');
        print("Data Mentah JSON: ${responSistem.body}");
      } else {
        print('Koneksi gagal dengan status code: ${responSistem.statusCode}');
      }
    } catch (e) {
      print('Terjadi kesalahan jaringan/sistem: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Uji Koneksi API')),
      body: const Center(
        child: Text('Cek hasilnya di Debug Console VS Code!')
      ),
    );
  }
}