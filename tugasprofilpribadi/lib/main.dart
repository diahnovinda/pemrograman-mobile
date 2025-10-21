import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profil Diah Novinda',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple.shade200),
        useMaterial3: true,
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade50,
      appBar: AppBar(
        title: const Text('Profil Pribadi'),
        backgroundColor: Colors.purple.shade200,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundColor: Colors.white,
              backgroundImage: AssetImage('assets/profil.jpg'),
              // jika ingin fallback icon saat gagal load:
              // child: Image.asset('assets/profile.jpg', fit: BoxFit.cover),
            ),
            const SizedBox(height: 16),
            const Text(
              'Nama: Diah Novinda',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.purple),
            ),
            const SizedBox(height: 8),
            const Text(
              'Umur: 20 tahun | Mahasiswa Sistem Informasi Semester 5',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.black87),
            ),
            const SizedBox(height: 8),
            const Text(
              'Hobi: Mendengarkan musik & menonton movie',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple.shade200,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const DetailProfilePage()),
                );
              },
              child: const Text('About me', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailProfilePage extends StatelessWidget {
  const DetailProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade50,
      appBar: AppBar(
        title: const Text('About me'),
        backgroundColor: Colors.purple.shade200,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24.0),
        children: <Widget>[
          const CircleAvatar(
            radius: 60,
            backgroundImage: AssetImage('assets/profil.jpg'),
          ),
          const SizedBox(height: 24),
          const Text(
            'Halo! Aku Diah Novinda, seorang mahasiswa semester 5 di prodi Sistem Informasi. '
                'Aku berumur 20 tahun dan memiliki ketertarikan besar pada hal-hal yang membuat hati tenang seperti musik dan film. '
                'Aku suka menonton movie di waktu senggang dan mendengarkan musik sambil melamun. '
                'Aku orangnya cukup tenang, tapi punya rasa ingin tahu tinggi terhadap dunia teknologi dan desain.',
            style: TextStyle(fontSize: 16, color: Colors.black87, height: 1.5),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
