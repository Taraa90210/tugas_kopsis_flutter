//  Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(title: const Text('Koperasi Sekolah')),
//         body: Card(
//           margin: const EdgeInsets.all(12),
//           child: ListTile(
//             leading: Icon(jenisBarang == 'ATK' ? Icons.edit : jenisBarang == 'Makanan' ? Icons.fastfood : Icons.local_drink ),
//             title:  const Text(
//               'Teh Gelas',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             subtitle: const Text('Anggota Rp3.000 | Umum Rp3.500'),
//             trailing: Text(
//               'Stok ' + stok.toString(),
//               style: TextStyle(color: stok == 0 ? Colors.red : Colors.black),
//             ),
//           ),
//         ),
//       ),
//     );
//   }