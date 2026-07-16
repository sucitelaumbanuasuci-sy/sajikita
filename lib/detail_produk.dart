// lib/detail_produk.dart
import 'package:flutter/material.dart';

class HalamanDetail extends StatelessWidget {
  final Map<String, dynamic> produk;
  
  HalamanDetail({required this.produk});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(produk['nama'])),
      body: Column(
        children: [
          Image.network(produk['gambar'], height: 250, width: double.infinity, fit: BoxFit.cover),
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(produk['nama'], style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                Text("Harga: Rp ${produk['harga']}", style: TextStyle(fontSize: 18, color: Colors.green)),
                SizedBox(height: 20),
                Text("Deskripsi: Makanan lezat ini adalah menu favorit pelanggan."),
              ],
            ),
          ),
        ],
      ),
    );
  }
}