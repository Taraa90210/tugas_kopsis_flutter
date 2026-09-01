// //Mengapa antarmuka disusun bertingkat(induk-anak), dan apa yang akan
// //terjadi bila semua bagian tertulis tanpa hierarki?
// //Jawab:
// //Karena tiap widget induk menentukan posisi dan aturan untuk anaknya
// //(contoh Center membuat anaknya berada di tengah). Jika tanpa hierarki, flutter tidak akan tahu posisi, urutan, 
// //dan keterkaitan antar elemen mana yang di atas, tengah, atau bawah 

// //

// //  Widget build(BuildContext context) {
// //     return MaterialApp(
// //       home: Scaffold(
// //         appBar: AppBar(title: const Text('Koperasi Sekolah')),
// //         body: Card(
// //           margin: const EdgeInsets.all(12),
// //           child: ListTile(
// //             leading: Icon(jenisBarang == 'ATK' ? Icons.edit : jenisBarang == 'Makanan' ? Icons.fastfood : Icons.local_drink ),
// //             title:  const Text(
// //               'Teh Gelas',
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //             ),
// //             subtitle: const Text('Anggota Rp3.000 | Umum Rp3.500'),
// //             trailing: Text(
// //               'Stok ' + stok.toString(),
// //               style: TextStyle(color: stok == 0 ? Colors.red : Colors.black),
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //

//   @override
//   Widget build(BuildContext context) {
//     final barangYangTersedia = barangTersedia();
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(title: const Text('Koperasi Sekolah')),
//         body: ListView.builder(
//           itemCount: barangYangTersedia.length,
//           itemBuilder: (context, index) {
//             final barang = barangYangTersedia[index];
//             return Card(
//               margin: const EdgeInsets.all(8),
//               child: ListTile(
//                 leading: const Icon(Icons.inventory_2),
//                 title: Text(barang['nama']),
//                 subtitle: Text('Anggota Rp' + barang['anggota'].toString()),
//                 trailing: Text('Stok' + barang['stok'].toString()),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }