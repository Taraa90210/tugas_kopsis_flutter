import 'package:flutter/material.dart';
import 'barang_card.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int stok = 0;

  String jenisBarang = 'Minuman';

  final List<Map<String, dynamic>> daftarBarang = [
    {'nama': 'Buku Tulis', 'kategori': 'ATK', 'anggota': 3000, 'umum' : 3500, 'stok': 30, 'sorot': true},
    {'nama': 'Pensil', 'kategori': 'ATK', 'anggota': 1500, 'umum' : 2000, 'stok': 67},
    {'nama': 'Krayon', 'kategori': 'ATK', 'anggota': 8000, 'umum' : 9000, 'stok': 34},
    {'nama': 'Penghapus', 'kategori': 'ATK', 'anggota': 3000, 'umum' : 3500, 'stok': 20},
    {'nama': 'Rautan', 'kategori': 'ATK', 'anggota': 2000, 'umum' : 2500, 'stok':21, 'sorot': true},
    {'nama': 'Pulpen', 'kategori': 'ATK', 'anggota': 2500, 'umum' : 3000, 'stok':78, 'sorot': true},
    {'nama': 'Roti Isi Selai Keju', 'kategori': 'Makanan', 'anggota': 3000, 'umum' : 3500, 'stok':13},
    {'nama': 'Teh Kotak', 'kategori': 'Minuman', 'anggota': 4000, 'umum' : 5000, 'stok':43},
    {'nama': 'Kue Sus', 'kategori': 'Makanan', 'anggota': 3000, 'umum' : 3500, 'stok':100},
    {'nama': 'Susu Beruang', 'kategori': 'Minuman', 'anggota': 8000, 'umum' : 100000, 'stok':76},
    {'nama': 'Cincau Cappucino', 'kategori': 'Minuman', 'anggota': 4000, 'umum' : 5000, 'stok':47},
  ];

  List<Map<String, dynamic>> barangTersedia() {
    List<Map<String, dynamic>> hasil = [];
    for (int i = 0; i < daftarBarang.length; i++) {
      if (daftarBarang[i]['stok'] > 0) {
        hasil.add(daftarBarang[i]);
      }
    }
    return hasil;
  }

  late TextEditingController _controller;
  String kataCari = '';

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final barangYangTersedia = barangTersedia();
    final hasilCari = daftarBarang.where((b) => b['nama'].toLowerCase().contains(kataCari)).toList();
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Koperasi Sekolah')),
          body: Column(
            children: [
              TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  hintText: 'Cari barang...',
                  prefixIcon: Icon(Icons.search)
                ),
                onChanged: (nilai) {
                  setState(() {
                    kataCari = nilai.toLowerCase();
                  });
                },
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: hasilCari.length,
                  itemBuilder: (context, index) {
                    final barang = hasilCari[index];
                    return BarangCard(
                      nama: barang['nama'],
                      kategori: barang['kategori'],
                      hargaAnggota: barang['anggota'],
                      stok: barang['stok'],
                      sorot: barang['sorot'] ?? false,
                    );
                  },
                ),
              ),
            ],
          ),
      ),
    );
  }
}