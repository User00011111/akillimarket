import 'package:flutter/material.dart';
import 'siparis_gecmisi.dart';


class Product {
  final String name;
  final double price;
  final String image;

  Product({
    required this.name,
    required this.price,
    required this.image,
  });
}

List<Product> urunler = [
  Product(name: 'İçim Şişe Ayran 1L', price: 45.50, image: 'assets/images/ayran.png'),
  Product(name: 'Ülker Tablet Sütlü Çikolata 70G', price: 149.0, image: 'assets/images/cikolata.png'),
  Product(name: 'Doritos Nacho Peynirli Mısır Cipsi Parti Boy 180G', price: 45.0, image: 'assets/images/cips.png'),
  Product(name: 'İndomie Köri Çeşnili Noodle 75G x 5li Paket', price: 69.95, image: 'assets/images/noodle.png'),
  Product(name: 'Sütaş Tam Yağlı Beyaz Peynir 900Gr', price: 215.0, image: 'assets/images/peynir.png'),
  Product(name: 'Duru Pilavlık Pirinç 5Kg', price: 715.71, image: 'assets/images/pirinc.png'),
  Product(name: 'Superfresh Pizza King 4lü 780G', price: 264.95, image: 'assets/images/pizza.png'),
  Product(name: 'Doğal Siyah Zeytin Salamura 450Gr', price: 99.75, image: 'assets/images/siyahzeytin.png'),
  Product(name: 'Sütaş Tam Yağlı Süt 1L', price: 43.50, image: 'assets/images/sut.png'),
  Product(name: 'Erpiliç Bonfile', price: 370.0, image: 'assets/images/tavuk.png'),
  Product(name: 'Söke Un 1Kg', price: 129.0, image: 'assets/images/un.png'),
  Product(name: 'Cem Çizik Yeşil Zeytin 1Kg', price: 219.0, image: 'assets/images/yesilzeytin.png'),
  Product(name: 'Sütaş Kaymaksız Yoğurt 1000G', price: 67.50, image: 'assets/images/yogurt.png'),
  Product(name: 'Sütaş Tereyağı 200Gr', price: 131.75, image: 'assets/images/tereyag.png'),
  Product(name: 'Sütlü Bitter & Beyaz Çikolata Dondurma 900ml', price: 139.50, image: 'assets/images/dondurma.png'),
  Product(name: 'İri Pilavlık Bulgur 1Kg', price: 96.0, image: 'assets/images/bulgur.png'),
  Product(name: 'Heinz Ketçap 505Gr', price: 103.0, image: 'assets/images/ketcap.png'),
  Product(name: 'Pınar Labne 750g', price: 109.0, image: 'assets/images/labne.png'),
  Product(name: 'Heinz Mayonez 505Gr', price: 103.0, image: 'assets/images/mayonez.png'),
  Product(name: 'Mc Vities Sütlü Kakaolu Kremalı Bisküvi 290Gr', price: 100.0, image: 'assets/images/biskuvi.png'),
];
class UrunlerScreen extends StatelessWidget {
  const UrunlerScreen({super.key}); 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ürünler'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              
            },
          ),
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              // Geçmiş simgesine basınca Sipariş Geçmişi ekranı açılıyor.
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SiparisGecmisiPage(gecmis: urunler),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: urunler.length,
        itemBuilder: (context, index) {
          final urun = urunler[index];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                children: [
                  Image.asset(
                    urun.image,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      color: const Color.fromRGBO(0, 0, 0, 0.5),
                      child: Text(
                        '${urun.name} - ₺${urun.price.toStringAsFixed(2)}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}