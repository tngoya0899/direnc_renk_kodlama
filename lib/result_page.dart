import 'package:direnc_kodlama/hesap.dart';
import 'package:direnc_kodlama/textbilgi.dart';
import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  Bilgi? direnc;
  ResultPage({this.direnc});
  Hesap? hesap1;

  @override
  Widget build(BuildContext context) {
    hesap1 = Hesap(bilgi: direnc);
    return Scaffold(
      appBar: AppBar(
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1.0),
          child: Container(height: 1, color: Colors.black87),
        ),
        centerTitle: true,
        title: Text(
          //  hesap1!.Hesaplama()!.toInt().toString(),
          'SONUÇ',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontSize: 18,
          ),
        ),
      ),
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        // crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 8,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text('\u03A9', style: TextStyle(fontSize: 30)),
                Text(
                  hesap1?.Hesaplama() ?? ' LÜTFEN DİRENÇ DEĞERLERİ GİRİN',
                  style: TextStyle(fontSize: 18),
                ),
                Text('\u03A9', style: TextStyle(fontSize: 30)),
              ],
            ),
          ),

          Expanded(
            flex: 1,
            child: Container(
              width: 200,
              margin: EdgeInsets.all(10),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightBlueAccent,
                  side: BorderSide(color: Colors.black),
                ),

                child: Text(
                  'GERİ DÖN',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
