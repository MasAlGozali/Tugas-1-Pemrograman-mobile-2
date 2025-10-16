import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Data Diri & Mata Kuliah',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: DataDiriPage(),
    );
  }
}

class DataDiriPage extends StatefulWidget {
  @override
  _DataDiriPageState createState() => _DataDiriPageState();
}

class _DataDiriPageState extends State<DataDiriPage> {
  final String nama = "Muhamad Al Ghpozali";
  final String nim = "23552011089";

  final List<String> mataKuliah = [
    "Bahasa Indonesia",
    "Keamanan Informasi",
    "Keamanan Jaringan",
    "Pemrograman Mobile 2",
    "Pemrograman Web 1",
    "Sistem Informasi Enterprise",
    "Sistem Mikroprosesor",
  ];

  final Map<String, TextEditingController> nilaiControllers = {};

  String? kataMotivasi;

  @override
  void initState() {
    super.initState();
    for (var mk in mataKuliah) {
      nilaiControllers[mk] = TextEditingController();
    }
  }

  @override
  void dispose() {
    for (var c in nilaiControllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<String> getKataMotivasi() async {
    // simulasi asynchronous (misalnya ambil dari server)
    await Future.delayed(Duration(seconds: 2));
    return "Jangan takut gagal, karena kegagalan adalah bagian dari proses menuju sukses! 🚀";
  }

  void tampilkanMotivasi() async {
    setState(() {
      kataMotivasi = null;
    });
    final motivasi = await getKataMotivasi();
    setState(() {
      kataMotivasi = motivasi;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Data Diri & Mata Kuliah')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            // Bagian Data Diri
            Text(
              'Data Diri:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text('Nama: $nama'),
            Text('NIM: $nim'),
            const SizedBox(height: 20),

            // Bagian Daftar Mata Kuliah
            Text(
              'List Mata Kuliah:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            ...mataKuliah.map((mk) {
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 6),
                child: ListTile(
                  title: Text(mk),
                  subtitle: TextField(
                    controller: nilaiControllers[mk],
                    decoration: InputDecoration(
                      labelText: 'Harapan Nilai',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              );
            }).toList(),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: tampilkanMotivasi,
              child: Text('Tampilkan Kata Motivasi (Async)'),
            ),
            const SizedBox(height: 16),

            if (kataMotivasi == null)
              const Center(child: CircularProgressIndicator())
            else
              Text(
                kataMotivasi!,
                style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
                textAlign: TextAlign.center,
              ),
          ],
        ),
      ),
    );
  }
}
