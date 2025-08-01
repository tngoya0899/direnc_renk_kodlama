import 'dart:math';

import 'package:direnc_kodlama/textbilgi.dart';

class Hesap {
  Bilgi? bilgi;
  Hesap({this.bilgi});

  String? Hesaplama() {
    final b = bilgi;
    if (b == null || b.basamakListesi == null || b.renkListesi == null) {
      return 'Direnç değerlerini girin';
    }
    final basamaklar = b.basamakListesi!.length;
    if (basamaklar < 4 || basamaklar > 5) {
      return 'Lütfen 4 Ya Da 5 Bant Seçin!!';
    }
    if (basamaklar == 4) {
      String? sayi1 = bilgi!.basamakListesi?[0].toInt().toString();
      String? sayi2 = bilgi!.basamakListesi?[1].toInt().toString();
      String? sayi3 = sayi1! + sayi2!;
      double? sonuc = double.parse(sayi3);
      sonuc *= pow(10, bilgi!.basamakListesi![2]).toDouble();
      double tolerans = bilgi!.basamakListesi![3];
      if (tolerans != 0.10 && tolerans != 0.05) {
        tolerans = 0.20;
      }
      double ust = sonuc + (sonuc * tolerans);
      double alt = sonuc - (sonuc * tolerans);
      return '${ust.toStringAsFixed(0)} R - ${alt.toStringAsFixed(0)} R  ARALIĞINDA';
    }

    if (basamaklar == 5) {
      String? sayi1 = bilgi!.basamakListesi?[0].toInt().toString();
      String? sayi2 = bilgi!.basamakListesi?[1].toInt().toString();
      String? sayi3 = bilgi!.basamakListesi?[2].toInt().toString();

      String? sayi4 = sayi1! + sayi2! + sayi3!;
      double? sonuc = double.parse(sayi4);
      sonuc *= pow(10, bilgi!.basamakListesi![3]).toDouble();
      double tolerans = bilgi!.basamakListesi![4];
      double ust = sonuc + (sonuc * tolerans);
      double alt = sonuc - (sonuc * tolerans);
      return '${ust.toStringAsFixed(0)} R - ${alt.toStringAsFixed(0)} R  ARALIĞINDA';
    }
  }
}
