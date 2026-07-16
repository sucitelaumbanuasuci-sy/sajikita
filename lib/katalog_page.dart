import 'package:flutter/material.dart';
import 'checkout_page.dart';
import 'detail_produk.dart';

class KatalogPelanggan extends StatefulWidget {
  @override
  _KatalogPelangganState createState() => _KatalogPelangganState();
}

class _KatalogPelangganState extends State<KatalogPelanggan> {
  // Daftar Menu
  final List<Map<String, dynamic>> menu = [
    {"nama": "Banana bomb", "harga": 15000, "gambar": "gambar/banana_bomb.jpg", "rating": "4.7"},
    {"nama": "Sate Ayam Madura", "harga": 20000, "gambar": "gambar/sate_ayam_madura.jpg", "rating": "4.9"},
    {"nama": "Bakso Mercon", "harga": 18000, "gambar": "gambar/bakso_mercon.jpg", "rating": "4.6"},
    {"nama": "Nasi Goreng Spesial", "harga": 30000, "gambar": "gambar/nasi_goreng_spesial.jpg", "rating": "4.8"},
    {"nama": "Mie Ayam Jamur", "harga": 12000, "gambar": "gambar/mie_ayam_jamur.jpg", "rating": "4.5"},
    {"nama": "Es Teh Manis Jumbo", "harga": 5000, "gambar": "gambar/es_teh_jumbo.jpg", "rating": "4.9"},
    {"nama": "Pisang Keju Cokelat", "harga": 10000, "gambar": "gambar/pisang_keju.jpg", "rating": "4.4"},
  ];

  List<Map<String, dynamic>> keranjang = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Menu Resto"),
        backgroundColor: Colors.green,
        actions: [
          // Tombol Keranjang yang selalu muncul
          IconButton(
            icon: Stack(
              children: [
                Icon(Icons.shopping_cart),
                if (keranjang.isNotEmpty)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      padding: EdgeInsets.all(2),
                      decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                      child: Text('${keranjang.length}', style: TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
              ],
            ),
            onPressed: () {
              if (keranjang.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Keranjang masih kosong!")));
              } else {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => HalamanCheckout(
                      keranjang: keranjang,
                      onCheckoutSuccess: () => setState(() => keranjang.clear()),
                    ),
                  ),
                );
              }
            },
          ),
        ],
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(10),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.75,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: menu.length,
        itemBuilder: (context, i) => Card(
          child: InkWell(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => HalamanDetail(produk: menu[i]))),
            child: Column(
              children: [
                Expanded(child: Image.asset(menu[i]['gambar'], fit: BoxFit.cover, width: double.infinity)),
                Padding(
                  padding: EdgeInsets.all(8),
                  child: Column(
                    children: [
                      Text(menu[i]['nama'], style: TextStyle(fontWeight: FontWeight.bold)),
                      Text("Rp ${menu[i]['harga']}", style: TextStyle(color: Colors.green)),
                      ElevatedButton(
                        onPressed: () {
                          setState(() => keranjang.add(menu[i]));
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${menu[i]['nama']} ditambahkan!"), duration: Duration(milliseconds: 500)));
                        },
                        child: Text("Tambah"),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}