import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Koperasi Sekolah')),
        body: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Buku Tulis'),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('Anggota: Rp3.000'),
                  const SizedBox(height: 8),
                  Text('Umum: Rp3.000'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
//Mengapa antarmuka disusun bertingkat(induk-anak), dan apa yang akan
//terjadi bila semua bagian tertulis tanpa hierarki?
//Jawab:
//Karena tiap widget induk menentukan posisi dan aturan untuk anaknya
//(contoh Center membuat anaknya berada di tengah). Jika tanpa hierarki, flutter tidak akan tahu posisi, urutan, 
//dan keterkaitan antar elemen mana yang di atas, tengah, atau bawah 