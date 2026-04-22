import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'ana_sayfa.dart';

class GirisSayfasi extends StatefulWidget {
  const GirisSayfasi({super.key});

  @override
  State<GirisSayfasi> createState() => _GirisSayfasiState();
}

class _GirisSayfasiState extends State<GirisSayfasi> {
  final TextEditingController _kullaniciAdiController = TextEditingController();
  final TextEditingController _sifreController = TextEditingController();
  bool hatirla = false;

  Future<void> girisYap() async {
    String kullanici = _kullaniciAdiController.text.trim();
    String sifre = _sifreController.text.trim();

    if (kullanici.isEmpty || sifre.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lütfen tüm alanları doldurun!')),
      );
      return;
    }

   if (kullanici == "admin" && sifre == "1234") {
  if (hatirla) {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('girisYapildi', true);
  }

  if (!mounted) return; 
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => const AnaSayfa()),
  );

    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Kullanıcı adı veya şifre hatalı!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.lock, size: 80, color: Colors.green),
                const SizedBox(height: 20),
                const Text(
                  'Giriş Yap',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: _kullaniciAdiController,
                  decoration: const InputDecoration(
                    labelText: 'Kullanıcı Adı',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: _sifreController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Şifre',
                    border: OutlineInputBorder(),
                  ),
                ),
                Row(
                  children: [
                    Checkbox(
                      value: hatirla,
                      onChanged: (val) {
                        setState(() => hatirla = val ?? false);
                      },
                    ),
                    const Text("Beni hatırla"),
                  ],
                ),
                const SizedBox(height: 15),
                ElevatedButton(
                  onPressed: girisYap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 80, vertical: 14),
                  ),
                  child: const Text(
                    'Giriş Yap',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}