import 'package:flutter/material.dart';

class Btn extends StatelessWidget {
  const Btn({
    super.key,
    this.onPressed,
    required this.text,
    required this.icon,
  });
  final void Function()? onPressed;
  final String text;
  final Icon icon;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.all(10),
        backgroundColor: Color(0xff8050C5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Row(
        spacing: 10,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xffffffff),
              fontSize: 19,
              fontWeight: FontWeight.w700,
              fontFamily: 'Poppins',
            ),
          ),
          icon,
        ],
      ),
    );
  }
}
