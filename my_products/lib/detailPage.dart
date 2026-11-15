import 'package:flutter/material.dart';

String formatRupiah(int angka) {
  final teks = angka.toString();
  final buffer = StringBuffer();
  for (int i = 0; i < teks.length; i++) {
    if (i > 0 && (teks.length - i) % 3 == 0) {
      buffer.write('.');
    }
    buffer.write(teks[i]);
  }
  return 'Rp. $buffer';
}

class DetailPage extends StatelessWidget {
  final String nama, deskripsi, gambar;
  final int harga;

  const DetailPage({
    super.key,
    required this.nama,
    required this.harga,
    required this.deskripsi,
    required this.gambar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(nama),
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(15),
        child: Card(
          color: Colors.white,
          child: Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                ClipRRect(
                  borderRadius: .circular(10),
                  child: Image.network(
                    gambar,
                    width: double.infinity,
                    height: 250,
                    fit: .cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: double.infinity,
                        height: 250,
                        color: Colors.pink.shade100,
                        child: Icon(
                          Icons.restaurant,
                          size: 60,
                          color: Colors.white,
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 20),
                Text(nama),
                SizedBox(height: 10),
                Text(formatRupiah(harga)),
                Divider(height: 30, color: const Color.fromARGB(255, 0, 0, 0)),
                SizedBox(height: 20),
                Text(deskripsi),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
