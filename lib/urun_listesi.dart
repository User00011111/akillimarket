import 'package:flutter/material.dart';
import 'urunler.dart';

class UrunListesi extends StatelessWidget {
  final Function(Product) sepeteEkle;
  final Function(Product)? urunCikar; // Opsiyonel eklendi.

  const UrunListesi({super.key, required this.sepeteEkle, this.urunCikar});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: urunler.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.75,
      ),
      itemBuilder: (context, index) {
        final urun = urunler[index];
        return Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          elevation: 3,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Image.asset(
                  urun.image,
                  fit: BoxFit.contain,
                ),
              ),
              Text(urun.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text('${urun.price.toStringAsFixed(2)} ₺'),
              ElevatedButton(
                onPressed: () => sepeteEkle(urun),
                child: const Text('Sepete Ekle'),
              ),
            ],
          ),
        );
      },
    );
  }
}