import 'package:flutter/material.dart';
import 'urunler.dart';
import 'siparis_gecmisi.dart';

class KartPage extends StatefulWidget {
  final List<Product> sepet;
  final Function(Product) urunCikar;
  final List<Product> siparisGecmisi;

  const KartPage({
    super.key,
    required this.sepet,
    required this.urunCikar,
    required this.siparisGecmisi,
  });

  @override
  State<KartPage> createState() => _KartPageState();
}

class _KartPageState extends State<KartPage>
    with SingleTickerProviderStateMixin {
  bool siparisTamamlandi = false;
  String durum = '';
  late AnimationController _controller;
  late Animation<double> _animasyon;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _animasyon = Tween<double>(begin: -100, end: 300).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  void siparisiTamamla() async {
    if (widget.sepet.isEmpty) return;

    setState(() {
      siparisTamamlandi = true;
      durum = 'Siparişiniz alındı 🚀';
    });

    _controller.forward();

    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => durum = 'Kargoya verildi 📦');

    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => durum = 'Teslim edildi ✅');

    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;

    // Sipariş geçmişine ekle
    widget.siparisGecmisi.addAll(widget.sepet);

    // Sepeti temizle
    widget.sepet.clear();

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            SiparisGecmisiPage(gecmis: widget.siparisGecmisi),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double toplamFiyat = widget.sepet.fold(0, (t, e) => t + e.price);

    return Scaffold(
      appBar: AppBar(title: const Text('Sepetim')),
      body: widget.sepet.isEmpty
          ? const Center(child: Text('Sepetiniz boş'))
          : ListView.builder(
              itemCount: widget.sepet.length,
              itemBuilder: (context, index) {
                final urun = widget.sepet[index];
                return ListTile(
                  leading: Image.asset(
                    urun.image,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                  title: Text(urun.name),
                  subtitle: Text('${urun.price.toStringAsFixed(2)} ₺'),
                  trailing: IconButton(
                    icon: const Icon(Icons.remove_circle, color: Colors.red),
                    onPressed: () {
                      widget.urunCikar(urun);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${urun.name} sepetten çıkarıldı!'),
                        ),
                      );
                      setState(() {});
                    },
                  ),
                );
              },
            ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(12),
        color: Colors.green.shade100,
        child: siparisTamamlandi
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedBuilder(
                    animation: _controller,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(_animasyon.value, 0),
                        child: const Icon(Icons.local_shipping,
                            size: 60, color: Colors.green),
                      );
                    },
                  ),
                  Text(
                    durum,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              )
            : Row(
                children: [
                  Expanded(
                    child: Text(
                      'Toplam: ${toplamFiyat.toStringAsFixed(2)} ₺',
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: siparisiTamamla,
                    child: const Text('Siparişi Tamamla'),
                  ),
                ],
              ),
      ),
    );
  }
}