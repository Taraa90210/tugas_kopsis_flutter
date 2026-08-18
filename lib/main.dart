import 'package:flutter/material.dart';

void main() {
 runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Koperasi Sekolah')),
        body: const Center(child: Text('Kasir Koperasi')),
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