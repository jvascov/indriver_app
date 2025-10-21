import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  String text;
  Function(String text)? onChanged;
  IconData icon;
  EdgeInsetsGeometry margin;

  CustomTextField({
    required this.text,
    required this.icon,
    required this.onChanged,
    this.margin = const EdgeInsets.only(top: 20, left: 20, right: 20),
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      margin: margin,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15),
          bottomRight: Radius.circular(15),
        ),
      ),
      child: TextFormField(
        onChanged: (text) {
          onChanged!(text);
        },
        decoration: InputDecoration(
          border: InputBorder.none,
          label: Text(text),
          prefixIcon: Container(
            margin: const EdgeInsets.only(top: 11),
            child: Wrap(
              alignment: WrapAlignment.spaceEvenly,
              children: [
                Icon(icon),
                Container(height: 20, width: 1, color: Colors.grey),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
