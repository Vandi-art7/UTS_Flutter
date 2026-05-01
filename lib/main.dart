import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'UTS Mobile Device', home: WelcomeScreen());
  }
}

// ================= halaman 1 =================
class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Beranda")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Hallo, Selamat Datang",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 20),

              Text(
                "Aplikasi ini dibuat bertujuan untuk memenuhi tugas Ujian Tengah Semester pada mata kuliah Mobile Device Programming.",
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 30),

              ElevatedButton(
                child: Text("Biodata Saya"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MahasiswaScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= Halaman 2 =================
class MahasiswaScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Biodata")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // foto saya
            CircleAvatar(
              radius: 70,
              backgroundImage: AssetImage('assets/DSC_5456ar.jpg'),
            ),

            SizedBox(height: 20),

            Text("Nama : Muhamad Andika Soli Vandi"),
            Text("NIM : 224140192"),
            Text("Kelas : 4 ITA 2"),
            Text("Prodi : Teknik Informatika"),

            SizedBox(height: 30),

            ElevatedButton(
              child: Text("Tentang Kampus Saya"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => KampusScreen()),
                );
              },
            ),

            SizedBox(height: 10),

            ElevatedButton(
              child: Text("Kembali"),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ================ Halaman 3 =================
class KampusScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Universitas")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Foto Wiga
            CircleAvatar(
              radius: 75,
              backgroundImage: AssetImage('assets/wiga.png'),
            ),

            SizedBox(height: 20),

            Text(
              "Institut Teknologi dan Bisnis Widya Gama Lumajang",
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 20),

            Text(
              "ITB Widya Gama Lumajang merupakan salah satu perguruan tinggi di Jawa Timur yang menyediakan program studi seperti informatika, manajemen, dan akuntansi, serta berfokus pada pengembangan keterampilan mahasiswa agar siap menghadapi dunia kerja.",
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 20),

            Text(
              "Alamat:\nJl. Gatot Subroto No.4, Karangsari, Kec. Sukodono, Kabupaten Lumajang, Jawa Timur 67352.",
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 10),

            Text(
              "Website:\nitbwigalumajang.ac.id",
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 30),

            ElevatedButton(
              child: Text("Kembali"),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
