import 'package:flutter/material.dart';

class TextElement {
  final int id;
  String content;
  double x;
  double y;
  double fontSize;
  FontWeight fontWeight;
  FontStyle fontStyle;
  TextDecoration decoration;
  TextAlign textAlign;
  Color color;

  TextElement({
    required this.id,
    this.content = 'New Text',
    this.x = 50,
    this.y = 50,
    this.fontSize = 24.0,
    this.fontWeight = FontWeight.normal,
    this.fontStyle = FontStyle.normal,
    this.decoration = TextDecoration.none,
    this.textAlign = TextAlign.center,
    this.color = Colors.black,
  });

  TextElement clone() {
    return TextElement(
      id: id,
      content: content,
      x: x,
      y: y,
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontStyle: fontStyle,
      decoration: decoration,
      textAlign: textAlign,
      color: color,
    );
  }
}