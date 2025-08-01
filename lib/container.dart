import 'package:flutter/material.dart';

class RenkKutu extends StatelessWidget {
  final Color? renk;
  final int? basamak;
  final void Function()? onpress;
  final Widget? child;
  final String? renkadi;
  final int? renkno;
  RenkKutu({
    this.renk,
    this.basamak,
    this.onpress,
    this.child,
    this.renkadi,
    this.renkno,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onpress,
      child: Container(
        width: 100,
        height: 100,
        margin: EdgeInsets.all(10),
        child: Center(
          child: Text(
            renkadi!,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: renkno == 1 ? Colors.white : Colors.black,
            ),
          ),
        ),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black, width: 1),
          color: renk,
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
