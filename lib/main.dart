import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  int stok = 0;
  String jenisBarang = 'Minuman';
  final List<Map<String, dynamic>> daftarBarang = [
    {'nama': 'Buku Tulis', 'anggota': 3000, 'umum' : 3500, 'stok': 40},
    {'nama': 'Pensil', 'anggota': 1500, 'umum' : 2000, 'stok': 67},
    {'nama': 'Krayon', 'anggota': 8000, 'umum' : 9000, 'stok': 34},
    {'nama': 'Penghapus', 'anggota': 3000, 'umum' : 3500, 'stok':50},
    {'nama': 'Rautan', 'anggota': 2000, 'umum' : 2500, 'stok':21},
    {'nama': 'Pulpen', 'anggota': 2500, 'umum' : 3000, 'stok':78},
    {'nama': 'Roti Isi Selai Keju', 'anggota': 3000, 'umum' : 3500, 'stok':13},
    {'nama': 'Teh Kotak', 'anggota': 4000, 'umum' : 5000, 'stok':43},
    {'nama': 'Kue Sus', 'anggota': 3000, 'umum' : 3500, 'stok':100},
    {'nama': 'Susu Beruang', 'anggota': 8000, 'umum' : 100000, 'stok':76},
    {'nama': 'Cincau Cappucino', 'anggota': 4000, 'umum' : 5000, 'stok':47},
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Koperasi Sekolah')),
        body: ListView.builder(
          itemCount: daftarBarang.length,
          itemBuilder: (context, index) {
            final barang = daftarBarang[index];
            return Card(
              margin: const EdgeInsets.all(8),
              child: ListTile(
                leading: const Icon(Icons.inventory_2),
                title: Text(barang['nama']),
                subtitle: Text('Anggota Rp' + barang['anggota'].toString()),
                trailing: Text('Stok' + barang['stok'].toString()),
              ),
            );
          },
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