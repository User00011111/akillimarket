import 'package:flutter/material.dart';
import 'urunler.dart';

class SiparisGecmisiPage extends StatefulWidget {
  final List<Product> gecmis;

  // linter uyarısını yok sayıyoruz
  // ignore: prefer_const_constructors_in_immutables
  SiparisGecmisiPage({super.key, required this.gecmis});

  @override
  State<SiparisGecmisiPage> createState() => _SiparisGecmisiPageState();
}

class _SiparisGecmisiPageState extends State<SiparisGecmisiPage> {
  late List<Product> gecmisSiparisler;

  @override
  void initState() {
    super.initState();
    gecmisSiparisler = List.from(widget.gecmis);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sipariş Geçmişi')),
      body: Column(
        children: [
          Expanded(
            child: gecmisSiparisler.isEmpty
                ? const Center(child: Text('Henüz sipariş geçmişiniz yok.'))
                : ListView.builder(
                    itemCount: gecmisSiparisler.length,
                    itemBuilder: (context, index) {
                      final urun = gecmisSiparisler[index];
                      return ListTile(
                        leading: Image.asset(
                          urun.image,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        ),
                        title: Text(urun.name),
                        subtitle: Text('₺${urun.price.toStringAsFixed(2)}'),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  gecmisSiparisler.clear();
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Geçmişiniz temizlenmiştir.')),
                );
              },
              child: const Text('Geçmişi Temizle'),
            ),
          ),
        ],
      ),
    );
  }
}