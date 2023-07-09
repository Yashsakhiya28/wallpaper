import 'package:flutter/material.dart';

class CommonText extends StatelessWidget {
  final String string;
  final double? fontSize;

  final String? fontFamily;
  final FontWeight? fontWeight;
  final Color? color;
  final double? letterSpacing;
  final double? height;
  final TextAlign? textAlign;
  final FontStyle? fontStyle;
  final TextOverflow? overflow;
  final int? maxLines;
  final TextDecoration? textDecoration;
  final Color? decorationColor;

  const CommonText({
    Key? key,
    required this.string,
    this.color,
    this.height,
    this.fontFamily,
    this.textAlign,
    this.fontWeight,
    this.fontSize,
    this.letterSpacing,
    this.overflow,
    this.fontStyle,
    this.maxLines,
    this.textDecoration,
    this.decorationColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      string,
      maxLines: maxLines,
      overflow: overflow,
      softWrap: false,
      style: TextStyle(
          fontStyle: fontStyle,
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
          letterSpacing: letterSpacing,
          height: height,
          fontFamily: fontFamily,
          decoration: textDecoration,
          decorationColor: decorationColor),
      textAlign: textAlign,
    );
  }
}
