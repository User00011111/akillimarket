import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'giris_sayfasi.dart';
import 'ana_sayfa.dart';

class AnaSayfaWrapper extends StatefulWidget {
  const AnaSayfaWrapper({super.key});

  @override
  State<AnaSayfaWrapper> createState() => _AnaSayfaWrapperState();
}

class _AnaSayfaWrapperState extends State<AnaSayfaWrapper> {
  bool? girisYapildi;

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

  @override
  Widget build(BuildContext context) {
    if (girisYapildi == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (girisYapildi == true) {
      return const AnaSayfa();
    } else {
      return const GirisSayfasi();
    }
  }
}