import 'package:flutter/material.dart';
import 'urun_listesi.dart';
import 'urunler.dart';
import 'kart.dart';
import 'hosgeldiniz.dart';
import 'siparis_gecmisi.dart';

class AnaSayfa extends StatefulWidget {
  const AnaSayfa({super.key});

  @override
  State<AnaSayfa> createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  List<Product> sepet = [];
  List<Product> siparisGecmisi = [];

  void sepeteEkle(Product urun) {
    setState(() {
      sepet.add(urun);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${urun.name} sepete eklendi!')),
    );
  }

  void urunCikar(Product urun) {
    setState(() {
      sepet.remove(urun);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${urun.name} sepetten çıkarıldı!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ürün Ara'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HosgeldinizPage()),
          ),
        ),
        actions: [
          //  Arama butonu
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () async {
              final result = await showSearch<Product?>(
                context: context,
                delegate: UrunSearchDelegate(sepeteEkle: sepeteEkle),
              );
              if (result != null) {
                sepeteEkle(result);
              }
            },
          ),

          //  Sepet butonu
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => KartPage(
                        sepet: sepet,
                        urunCikar: urunCikar,
                        siparisGecmisi: siparisGecmisi,
                      ),
                    ),
                  ).then((_) => setState(() {}));
                },
              ),
              if (sepet.isNotEmpty)
                Positioned(
                  right: 6,
                  top: 6,
                  child: CircleAvatar(
                    radius: 9,
                    backgroundColor: Colors.red,
                    child: Text(
                      '${sepet.length}',
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
            ],
          ),//

          //  Sipariş Geçmişi
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      SiparisGecmisiPage(gecmis: siparisGecmisi),
                ),
              );
            },
          ),
        ],
      ),
      body: UrunListesi(
        sepeteEkle: sepeteEkle,
        urunCikar: urunCikar,
      ),
    );
  }
}

///  Arama Ekranı
class UrunSearchDelegate extends SearchDelegate<Product?> {
  final Function(Product) sepeteEkle;

  UrunSearchDelegate({required this.sepeteEkle});

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(icon: const Icon(Icons.clear), onPressed: () => query = ''),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => close(context, null));
  }

  @override
  Widget buildResults(BuildContext context) {
    final results = urunler
        .where((urun) => urun.name.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final urun = results[index];
        return ListTile(
          leading: Image.asset(urun.image,
              width: 50, height: 50, fit: BoxFit.cover),
          title: Text(urun.name),
          subtitle: Text('${urun.price.toStringAsFixed(2)} ₺'),
          trailing: ElevatedButton(
            onPressed: () {
              sepeteEkle(urun);
              close(context, urun);
            },
            child: const Text('Sepete Ekle'),
          ),
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return buildResults(context);
  }
}