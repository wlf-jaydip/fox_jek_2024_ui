import 'package:flutter/material.dart';

class Txt extends StatefulWidget {
  final String fontFamily;
  final String text;
  final Color color;
  final FontWeight fontWeight;
  final TextOverflow textOverflow;
  final double fontSize;

  const Txt(
      {required this.fontFamily,
      required this.color,
      required this.fontWeight,
      required this.textOverflow,
      required this.fontSize,
      required this.text});

  @override
  State<Txt> createState() => _TxtState();
}

class _TxtState extends State<Txt> {
  @override
  Widget build(BuildContext context) {
    return Text(
      widget.text,
      style: TextStyle(
        fontFamily: widget.fontFamily,
        color: widget.color,
        fontWeight: widget.fontWeight,
        overflow: widget.textOverflow,
        fontSize: widget.fontSize,
      ),
    );
  }
}
