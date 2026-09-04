import 'package:flutter/material.dart';
import 'keranjang_item.dart';

class BarangCard extends StatelessWidget {
  final String nama;
  final int hargaAnggota;
  final int stok;
  final String kategori;
  final bool sorot;

  const BarangCard({
    super.key,
    required this.nama,
    required this.hargaAnggota,
    required this.stok,
    required this.kategori,
    this.sorot = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      color: sorot == true
          ? Color.fromARGB(255, 204, 42, 42)
          : Color.fromARGB(255, 255, 255, 255),
      child: ListTile(
        leading: const Icon(
          Icons.inventory_2,
          color: Color.fromARGB(255, 41, 38, 38),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(nama, maxLines: 1, overflow: TextOverflow.ellipsis)),
              Text('Stok ' + stok.toString()
            ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(kategori),
            Text('Anggota Rp' + hargaAnggota.toString()),
          ],
        ),
        trailing: KeranjangItem(stok: stok, anggota: hargaAnggota),
      ),
    );
  }
}
