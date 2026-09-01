import 'package:flutter/material.dart';

class KeranjangItem extends StatefulWidget {
  final int stok;
  final int anggota;

  const KeranjangItem({super.key, required this.stok, required this.anggota});

  @override
  State<KeranjangItem> createState() => _KeranjangItemState();
}

class _KeranjangItemState extends State<KeranjangItem> {
  int jumlah = 1;

  @override
  void initState() { 
    super.initState();
    print('initState dipanggil');  
  }

  @override
  void dispose() {
    print('dispose dipanggil');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print('build dipanggil');
    int TotalHarga = widget.anggota * jumlah;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: () {
            setState(() {
              if (jumlah > 0) jumlah--;
            });
          },
          icon: const Icon(Icons.remove),
        ),
        Text(jumlah.toString()),
        IconButton(
          onPressed: () {
            setState(() {
              if (jumlah < widget.stok) {
                jumlah++; 
              }
              else {print('Tidak bisa menambah, melebihi stok!!');}
            });
            print(jumlah);
          },
          icon: const Icon(Icons.add),
        ),
        Text(TotalHarga.toString())
      ],
    );
  }
}
