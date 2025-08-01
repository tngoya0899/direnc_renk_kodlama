import 'package:direnc_kodlama/container.dart';
import 'package:direnc_kodlama/result_page.dart';
import 'package:direnc_kodlama/textbilgi.dart';
import 'package:flutter/material.dart';

class Direncinputpage extends StatefulWidget {
  @override
  State<Direncinputpage> createState() => _DirencinputpageState();
}

class _DirencinputpageState extends State<Direncinputpage> {
  List<Color> SecilenRenkler = [];
  List<double> Basamaklar = [];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Row(
            children: [
              buildExpanded(
                renk: Colors.black87,
                basamak: 0,
                renkadi: 'SİYAH',
                renkno: 1,
              ),
              buildExpanded(
                renk: Colors.brown[500]!,
                renkadi: 'KAHVE',
                renkno: 1,
                basamak: 1,
              ),
            ],
          ),
        ),
        Expanded(
          child: Row(
            children: [
              buildExpanded(
                renk: Colors.red,
                renkadi: 'KIRMIZI',
                renkno: 1,
                basamak: 2,
              ),
              buildExpanded(
                renk: Colors.orange,
                renkadi: 'TURUNCU',
                renkno: 0,
                basamak: 3,
              ),
            ],
          ),
        ),
        Expanded(
          child: Row(
            children: [
              buildExpanded(
                renk: Colors.yellow,
                renkadi: 'SARI',
                renkno: 0,
                basamak: 4,
              ),
              buildExpanded(
                renk: Colors.green,
                renkadi: 'YEŞİL',
                renkno: 0,
                basamak: 5,
              ),
            ],
          ),
        ),
        Expanded(
          child: Row(
            children: [
              buildExpanded(
                renk: Colors.blue,
                renkadi: 'MAVİ',
                renkno: 1,
                basamak: 6,
              ),
              buildExpanded(
                renk: Colors.purpleAccent,
                renkadi: 'MOR',
                renkno: 0,
                basamak: 7,
              ),
            ],
          ),
        ),
        Expanded(
          child: Row(
            children: [
              buildExpanded(
                renk: Colors.grey[600]!,
                renkadi: 'GRİ',
                renkno: 1,
                basamak: 8,
              ),
              buildExpanded(
                renk: Colors.white60,
                renkadi: 'BEYAZ',
                renkno: 0,
                basamak: 9,
              ),
            ],
          ),
        ),
        Divider(color: Colors.black87),
        Text(
          'TOLERANS RENKLERİ',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Expanded(
          child: Row(
            children: [
              buildExpanded(
                renk: Color(0xFFFFD700),
                renkadi: 'ALTIN',
                renkno: 1,
                basamak: 0.05,
              ),
              buildExpanded(
                renk: Color(0xFFC0C0C0),
                renkadi: 'GÜMÜŞ',
                renkno: 0,
                basamak: 0.10,
              ),
            ],
          ),
        ),
        SizedBox(height: 10),
        Divider(color: Colors.black87),
        Expanded(
          child: Container(
            padding: EdgeInsets.all(8),
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.start,
              // spacing: 8,
              // runSpacing: 8,
              children: SecilenRenkler.map((color) {
                return Card(
                  margin: EdgeInsets.zero,
                  color: color,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: Colors.black, width: 1),
                    // borderRadius: BorderRadius.circular(6),
                  ),
                  child: SizedBox(width: 40, height: 40),
                );
              }).toList(),
            ),
          ),
        ),

        Container(
          width: 100,
          child: ElevatedButton(
            onPressed: () {
              setState(() {
                if (SecilenRenkler.isNotEmpty) {
                  SecilenRenkler.removeLast();
                }
              });
            },
            child: Icon(Icons.remove),
            style: ElevatedButton.styleFrom(
              iconSize: 35,
              iconColor: Colors.black,
              side: BorderSide(color: Colors.black),
            ),
          ),
        ),

        SizedBox(height: 15),
        SizedBox(
          height: 50,
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.lightBlueAccent,
              shape: BeveledRectangleBorder(borderRadius: BorderRadius.zero),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ResultPage(
                    direnc: Bilgi(
                      renkListesi: SecilenRenkler,
                      basamakListesi: Basamaklar,
                    ),
                  ),
                ),
              ).then((_) {
                // Sayfadan dönünce çalışır
                setState(() {
                  Basamaklar.clear();
                  SecilenRenkler.clear();
                });
              });
            },
            child: Text(
              'HESAPLA',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.black87,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Expanded buildExpanded({
    required Color renk,
    required String renkadi,
    required int renkno,
    required double basamak,
  }) {
    return Expanded(
      child: RenkKutu(
        renk: renk,
        renkadi: renkadi,
        renkno: renkno,
        onpress: () {
          setState(() {
            if (SecilenRenkler.length < 5) {
              SecilenRenkler.add(renk);
              Basamaklar.add(basamak);
            } else {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    title: Text(
                      '${SecilenRenkler.length + 1} Adet Renk Seçtiniz En Fazla Beş Renk Seçebilirsiniz',
                    ),
                    actions: [
                      TextButton(
                        child: Text('BAŞA DÖN'),
                        onPressed: () {
                          Navigator.of(context).pop();
                          setState(() {
                            SecilenRenkler.clear();
                            Basamaklar.clear();
                          });
                        },
                      ),
                    ],
                  );
                },
              );
            }
          });
        },
      ),
    );
  }
}
