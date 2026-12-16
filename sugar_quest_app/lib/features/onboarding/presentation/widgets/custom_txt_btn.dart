import 'package:flutter/material.dart';

class CustomTxtBtn extends StatelessWidget {
  const CustomTxtBtn({
    super.key,
    required this.txt,
    this.onPressed,
    required this.color,
    this.align,
  });
  final TextAlign? align;
  final String txt;
  final void Function()? onPressed;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        txt,
        textAlign: align,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 15,
          fontWeight: FontWeight.w700,
          color: color,
          // color: Color(0xff6236A3),
        ),
      ),
    );
  }
}
