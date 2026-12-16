import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.onPressed,
    required this.text,
    this.icon,
  });
  final void Function()? onPressed;
  final String text;
  final IconData? icon;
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
            style: TextStyle(
              color: Color(0xffffffff),
              fontSize: 19,
              fontWeight: FontWeight.w700,
            ),
          ),
          Icon(icon, color: Color(0xffffffff), size: 24),
        ],
      ),
    );
  }
}
