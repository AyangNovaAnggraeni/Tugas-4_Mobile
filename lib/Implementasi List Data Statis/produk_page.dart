// File: lib/produk_page.dart

import 'package:flutter/material.dart';
import 'produk_model.dart'; // Impor model yang tadi kita buat

// Halaman utama yang berisi list produk
class ProdukPage extends StatelessWidget {
  ProdukPage({super.key});

  // 1. Buat List data statis (dummy) menggunakan Model
  final List<Produk> products = [
    Produk(
        nama: "Kulkas A",
        deskripsi: "Kulkas 2 pintu, hemat listrik",
        harga: 2500000,
        imageUrl: "https://picsum.photos/id/10/200"),
    Produk(
        nama: "TV B",
        deskripsi: "Smart TV 50 inch, 4K",
        harga: 5000000,
        imageUrl: "https://picsum.photos/id/20/200"),
    Produk(
        nama: "Mesin Cuci C",
        deskripsi: "Front loading, 7kg",
        harga: 3500000,
        imageUrl: "https://picsum.photos/id/30/200"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Produk"),
      ),
      // 2. Gunakan ListView.builder untuk menampilkan list
      body: ListView.builder(
        itemCount: products.length, // Beri tahu list ada berapa item
        itemBuilder: (context, index) {
          // 3. Panggil ItemProduk untuk setiap item
          return ItemProduk(produk: products[index]);
        },
      ),
    );
  }
}

// Widget terpisah untuk menampilkan SATU item produk
// Ini adalah praktik yang baik agar kode rapi (Separation of Concerns)
class ItemProduk extends StatelessWidget {
  final Produk produk;

  const ItemProduk({super.key, required this.produk});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8.0),
      child: ListTile(
        leading: Image.network(
          produk.imageUrl,
          width: 50,
          height: 50,
          fit: BoxFit.cover,
        ),
        title: Text(produk.nama,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(produk.deskripsi),
        trailing: Text(
          "Rp ${produk.harga}",
          style: const TextStyle(color: Colors.green, fontSize: 14),
        ),
        onTap: () {
          // Aksi saat di-tap
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Anda memilih ${produk.nama}")),
          );
        },
      ),
    );
  }
}

