import 'package:flutter/material.dart';

class CustomBottom extends StatelessWidget {
  Function()? onPressed;
  String text;
  Color color;
  Color textColor;
  FontWeight fontWeight;
  double fontSize;
  EdgeInsetsGeometry margin;

  CustomBottom({
    required this.text,
    required this.onPressed,
    this.color = Colors.white,
    this.textColor = Colors.black,
    this.fontWeight = FontWeight.bold,
    this.fontSize = 20,
    this.margin = const EdgeInsets.only(top: 20, left: 20, right: 20),
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      width: MediaQuery.of(context).size.width,
      // alignment: Alignment.center,
      margin: margin,
      child: ElevatedButton(
        onPressed: () {
          onPressed!();
        },
        style: ElevatedButton.styleFrom(backgroundColor: color),
        child: Text(
          text,
          style: TextStyle(
            color: textColor,
            fontSize: fontSize,
            fontWeight: fontWeight,
          ),
        ),
      ),
    );
  }
}
