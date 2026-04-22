import 'package:flutter/material.dart';
import 'ana_sayfa.dart';
import 'giris_sayfasi.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HosgeldinizPage extends StatefulWidget {
  const HosgeldinizPage({super.key});

  @override
  State<HosgeldinizPage> createState() => _HosgeldinizPageState();
}

class _HosgeldinizPageState extends State<HosgeldinizPage> {
  bool girisYapildi = false;

  @override
  void initState() {
    super.initState();
    _kontrolEt();
  }

  Future<void> _kontrolEt() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      girisYapildi = prefs.getBool('girisYapildi') ?? false;
    });
  }

  Future<void> _cikisYap() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('girisYapildi');
    setState(() {
      girisYapildi = false;
    });
  }

  void _alisveriseBasla() {
    if (!girisYapildi) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lütfen önce giriş yapınız!')),
      );
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const AnaSayfa()),
    );
  }

  void _girisSayfasinaGit() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const GirisSayfasi()),
    );
    _kontrolEt(); // geri dönünce giriş yapılmış mı kontrol et
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.shopping_cart_outlined, size: 100, color: Colors.green),
              const SizedBox(height: 20),
              const Text(
                "Akıllı Market'e Hoşgeldiniz!",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),

              // Alışverişe Başla Butonu
              ElevatedButton(
                onPressed: _alisveriseBasla,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(horizontal: 70, vertical: 14),
                ),
                child: const Text(
                  'Alışverişe Başla',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),

              const SizedBox(height: 15),

              //  Giriş Yap Butonu
              ElevatedButton(
                onPressed: _girisSayfasinaGit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey,
                  padding: const EdgeInsets.symmetric(horizontal: 90, vertical: 14),
                ),
                child: Text(
                  girisYapildi ? 'Giriş Yapıldı ✅' : 'Giriş Yap',
                  style: const TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),

              const SizedBox(height: 15),

              //  Çıkış Yap (sadece giriş yapılmışsa göster)
              if (girisYapildi)
                TextButton(
                  onPressed: _cikisYap,
                  child: const Text(
                    'Çıkış Yap',
                    style: TextStyle(color: Colors.red, fontSize: 16),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}