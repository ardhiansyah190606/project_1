import 'package:flutter/material.dart';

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

  Widget buildInfoItem(IconData icon, String title, String value) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil Saya"),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue, Color.fromARGB(255, 255, 255, 255)],
            ),
          ),
        ),
      ),

      body: Column(
        children: [
          const SizedBox(height: 30),

          // FOTO PROFILE (PAKAI ICON)
          Center(
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Color.fromARGB(255, 0, 191, 255), Color.fromARGB(255, 114, 203, 211)],
                ),
              ),
              child: const CircleAvatar(
                radius: 50,
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.person, // 👈 ICON MANUSIA
                  size: 60,
                  color: Colors.grey,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // DATA PROFIL
          buildInfoItem(Icons.person, "Nama", "Ardhiansyah Ichwan Putra"),
          buildInfoItem(Icons.email, "Email", "ardhiansyah@email.com"),
          buildInfoItem(Icons.phone, "Telepon", "081234567128"),
          buildInfoItem(Icons.location_on, "Alamat", "Surakarta, Indonesia"),
        ],
      ),
    );
  }
}