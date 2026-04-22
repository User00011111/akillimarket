import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:akillimarket/main.dart'; // main.dart importu

void main() {
  testWidgets('Uygulama açılıyor ve AnaSayfa görünür', (WidgetTester tester) async {
    // Uygulamayı başlat
    await tester.pumpWidget(const AkilliMarketApp()); // MyApp yerine AkilliMarketApp

    // AnaSayfa başlığının görünür olduğunu doğruladık.
    expect(find.text('Akıllı Market'), findsOneWidget);

    // Sepet ikonu görünür mü kontrol ettik.
    expect(find.byIcon(Icons.shopping_cart), findsOneWidget);
  });

  testWidgets('Sepete ürün ekleme testi', (WidgetTester tester) async {
    await tester.pumpWidget(const AkilliMarketApp());

    // İlk ürünün "Sepete Ekle" butonunu bul ve tıkla
    final sepeteEkleButonu = find.text('Sepete Ekle').first;
    await tester.tap(sepeteEkleButonu);
    await tester.pump(); // UI güncelleniyor

    // SnackBar mesajının çıktığını kontrol et
    expect(find.textContaining('sepete eklendi'), findsOneWidget);

    // Sepet ikonuna tıklayarak sepet sayfasına git
    await tester.tap(find.byIcon(Icons.shopping_cart));
    await tester.pumpAndSettle();

    // Sepet sayfasında ürünün gözüküp gözükmediğini kontrol et
    expect(find.textContaining('₺'), findsWidgets);
  });

  testWidgets('Sepetten ürün silme testi', (WidgetTester tester) async {
    await tester.pumpWidget(const AkilliMarketApp());

    // Sepete bir ürün ekle
    final sepeteEkleButonu = find.text('Sepete Ekle').first;
    await tester.tap(sepeteEkleButonu);
    await tester.pump();

    // Sepet sayfasına git
    await tester.tap(find.byIcon(Icons.shopping_cart));
    await tester.pumpAndSettle();

    // Sil butonuna tıkla
    final silButonu = find.byIcon(Icons.remove_circle).first; // delete yerine remove_circle
    await tester.tap(silButonu);
    await tester.pump();

    // SnackBar veya ürünün silindiğini kontrol et
    expect(find.textContaining('TL'), findsNothing);
  });
}