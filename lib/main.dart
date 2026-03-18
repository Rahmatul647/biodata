import 'package:flutter/material.dart';
import 'biodata.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final Biodata data = Biodata.getBiodata();

    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3), // biar lebih enak dilihat
      appBar: AppBar(
        title: const Text("Profile Pribadi"),
        centerTitle: true,
      ),
      body: Center(
        child: Card(
          elevation: 10,
          margin: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            width: 340, // 🔥 diperbesar
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 🔥 Foto lebih besar
                CircleAvatar(
                  radius: 85,
                  backgroundImage: AssetImage(data.foto),
                ),

                const SizedBox(height: 20),

                // 🔥 Nama lebih besar
                Text(
                  data.nama,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  "NIM: ${data.nim}",
                  style: const TextStyle(fontSize: 18),
                ),

                const SizedBox(height: 5),

                Text(
                  data.jurusan,
                  style: const TextStyle(fontSize: 18),
                ),

                const SizedBox(height: 10),

                Text(
                  "Umur: ${data.umur} tahun",
                  style: const TextStyle(fontSize: 18),
                ),

                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}