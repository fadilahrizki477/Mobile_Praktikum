import 'package:flutter/material.dart';
import 'package:my_products/detailPage.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> foods = const [
      {
        'nama': 'Salad Sayur Segar',
        'harga': 28000,
        'deskripsi': 'Aneka sayuran segar dengan tomat, timun, dan saus lemon. Sehat dan menyegarkan.',
        'gambar': 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=500&auto=format&fit=crop&q=60',
      },
      {
        'nama': 'Pancake Berry',
        'harga': 35000,
        'deskripsi': 'Pancake lembut dengan madu dan buah beri segar. Enak buat sarapan atau teman nongkrong.',
        'gambar': 'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=500&auto=format&fit=crop&q=60',
      },
      {
        'nama': 'Pizza Margherita',
        'harga': 65000,
        'deskripsi': 'Pizza klasik dengan saus tomat, keju mozzarella leleh, dan daun basil segar.',
        'gambar': 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=500&auto=format&fit=crop&q=60',
      },
      {
        'nama': 'Sate Bakar Spesial',
        'harga': 30000,
        'deskripsi': 'Tusukan daging bakar berbumbu rempah dengan aroma arang. Mantap dimakan bareng nasi.',
        'gambar': 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=500&auto=format&fit=crop&q=60',
      },
      {
        'nama': 'Rice Bowl Sayur',
        'harga': 32000,
        'deskripsi': 'Semangkuk nasi dengan topping sayuran warna-warni dan protein pilihan. Kenyang dan bergizi.',
        'gambar': 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=500&auto=format&fit=crop&q=60',
      },
      {
        'nama': 'Toast Alpukat Telur',
        'harga': 27000,
        'deskripsi': 'Roti panggang renyah dengan alpukat lembut dan telur setengah matang.',
        'gambar': 'https://images.unsplash.com/photo-1482049016688-2d3e1b311543?w=500&auto=format&fit=crop&q=60',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.restaurant_menu),
        title: Text('Daftar Makanan'),
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(15),
        itemCount: foods.length,
        itemBuilder: (context, index) {
          final food = foods[index];

          return Card(
            color: const Color.fromARGB(255, 254, 254, 254),
            margin: EdgeInsets.only(bottom: 15),
            child: ListTile(
              contentPadding: EdgeInsets.all(15),
              leading: ClipRRect(
                borderRadius: .circular(10),
                child: Image.network(
                  food['gambar'] as String,
                  width: 100,
                  height: 100,
                  fit: .cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 100,
                      height: 100,
                      color: Colors.white54,
                      child: Icon(
                        Icons.restaurant,
                        size: 40,
                        color: Colors.white,
                      ),
                    );
                  },
                ),
              ),
              title: Text(food['nama'] as String),
              subtitle: Text(formatRupiah(food['harga'] as int)),
              trailing: Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(
                      nama: food['nama'] as String,
                      harga: food['harga'] as int,
                      deskripsi: food['deskripsi'] as String,
                      gambar: food['gambar'] as String,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
