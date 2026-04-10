import 'package:flutter/material.dart';

class ProdukDetail extends StatefulWidget {
  final String? kodeProduk;
  final String? namaProduk;
  final int? harga;

  const ProdukDetail({Key? key, this.kodeProduk, this.namaProduk, this.harga})
      : super(key: key);

  @override
  _ProdukDetailState createState() => _ProdukDetailState();
}

class _ProdukDetailState extends State<ProdukDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Produk'),
        backgroundColor: Colors.indigo, // Memberi warna pada AppBar
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0), // Jarak dari pinggir layar
        child: Card( // Membuat kotak timbul agar lebih elegan
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Kotak mengikuti isi teks
              crossAxisAlignment: CrossAxisAlignment.start, // Rata kiri di dalam kotak
              children: [
                _infoBaris("Kode Produk", widget.kodeProduk),
                const Divider(), // Garis pembatas halus
                _infoBaris("Nama Produk", widget.namaProduk),
                const Divider(),
                _infoBaris("Harga", "Rp ${widget.harga}"),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Fungsi pembantu agar kodingan tidak berulang-ulang
  Widget _infoBaris(String label, String? nilai) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Text(
            "$label : ",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Expanded( // Agar teks panjang tidak error/melebihi layar
            child: Text(
              nilai ?? "-",
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}