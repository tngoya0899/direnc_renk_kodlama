import 'package:direnc_kodlama/DirencInputPage.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(DirencHomePage());
}

class DirencHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //   theme: ThemeData(),
      home: Scaffold(
        appBar: AppBar(
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(1.0),
            child: Container(height: 1, color: Colors.black87),
          ),
          centerTitle: true,
          title: Text(
            'RENKLER',
            style: TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        body: Direncinputpage(),
      ),
    );
  }
}
