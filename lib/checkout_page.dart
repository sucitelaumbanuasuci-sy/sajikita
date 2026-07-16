import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'data_transaksi.dart';

class HalamanCheckout extends StatefulWidget {
  final List<Map<String, dynamic>> keranjang;
  final VoidCallback onCheckoutSuccess;

  HalamanCheckout({required this.keranjang, required this.onCheckoutSuccess});

  @override
  _HalamanCheckoutState createState() => _HalamanCheckoutState();
}

class _HalamanCheckoutState extends State<HalamanCheckout> {
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _alamatController = TextEditingController();
  String? _metodeBayar;
  String? _metodePengiriman;

  // Fungsi proses pesan menggunakan url_launcher (Tanpa dart:html)
  Future<void> _prosesPesan() async {
    // Validasi input
    if (_namaController.text.isEmpty || _metodeBayar == null || _metodePengiriman == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Harap lengkapi semua data terlebih dahulu!")),
      );
      return;
    }

    // 1. Siapkan data
    int totalHarga = widget.keranjang.fold(0, (sum, item) => sum + (item['harga'] as int));
    String daftarMenu = widget.keranjang.map((e) => e['nama']).join(", ");

    // 2. Simpan ke database
    Transaksi.tambahTransaksi(_namaController.text, daftarMenu, totalHarga, _metodeBayar!, "Pending");

    // 3. Format & Buka WA
    final String pesan = "Halo Kasir, saya pesan:\nMenu: $daftarMenu\nTotal: Rp $totalHarga\nNama: ${_namaController.text}\nAlamat: ${_alamatController.text}\nMetode: $_metodePengiriman - $_metodeBayar";
    final Uri url = Uri.parse("https://wa.me/6281344756135?text=${Uri.encodeComponent(pesan)}");

    // Membuka WhatsApp
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Gagal membuka WhatsApp")),
      );
    }

    // 4. Selesai
    widget.onCheckoutSuccess();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Checkout"), backgroundColor: Colors.green),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _namaController, decoration: InputDecoration(labelText: "Nama Pemesan", border: OutlineInputBorder())),
            SizedBox(height: 10),
            TextField(controller: _alamatController, decoration: InputDecoration(labelText: "Alamat Lengkap", border: OutlineInputBorder())),
            
            Padding(padding: EdgeInsets.symmetric(vertical: 10), child: Text("Metode Pengiriman:", style: TextStyle(fontWeight: FontWeight.bold))),
            RadioListTile(title: Text("Ambil Sendiri"), value: "Ambil Sendiri", groupValue: _metodePengiriman, onChanged: (v) => setState(() => _metodePengiriman = v)),
            RadioListTile(title: Text("Diantar Kurir"), value: "Diantar", groupValue: _metodePengiriman, onChanged: (v) => setState(() => _metodePengiriman = v)),
            
            DropdownButtonFormField<String>(
              decoration: InputDecoration(labelText: "Metode Pembayaran", border: OutlineInputBorder()),
              value: _metodeBayar,
              items: ["OVO", "GoPay", "DANA", "Bank Transfer"].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => setState(() => _metodeBayar = v),
            ),
            
            SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green, padding: EdgeInsets.all(16)),
                onPressed: _prosesPesan, // Tidak perlu () => karena sudah async
                child: Text("BAYAR & KIRIM", style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}