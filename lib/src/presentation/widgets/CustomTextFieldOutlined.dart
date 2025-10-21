import 'package:flutter/material.dart';

class CustomTextFieldOutlined extends StatelessWidget {
  String text;
  IconData icon;
  EdgeInsetsGeometry margin;

  CustomTextFieldOutlined({
    required this.text,
    required this.icon,
    this.margin = const EdgeInsets.only(top: 20, left: 20, right: 20),
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      margin: margin,
      decoration: const BoxDecoration(
        /* color: Color.fromRGBO(255, 255, 255, 0.2),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(5),
          topRight: Radius.circular(5),
          bottomRight: Radius.circular(5),
          bottomLeft: Radius.circular(5),
        ), */
      ),
      child: TextFormField(
        decoration: InputDecoration(
          // border: InputBorder.none,
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(
              color: Color.fromARGB(255, 35, 161, 183),
              width: 1,
            ),
          ),
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(
              color: Color.fromARGB(255, 34, 101, 202),
              width: 1,
            ),
          ),
          label: Text(text, style: const TextStyle(color: Colors.white)),
          prefixIcon: Container(
            margin: const EdgeInsets.only(top: 11),
            child: Wrap(
              alignment: WrapAlignment.spaceEvenly,
              children: [
                Icon(icon, color: Colors.white),
                Container(height: 20, width: 1, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
