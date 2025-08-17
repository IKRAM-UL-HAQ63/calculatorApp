import 'package:flutter/material.dart';

class MyBuutton extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;
  final Color bgColor;
  final Color textColor;
  final double? fSize;

  const MyBuutton({
    Key? key,
    required this.title,
    required this.onPressed,
    required this.bgColor,
    required this.textColor,
    this.fSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: bgColor,
            shape: CircleBorder(),
            fixedSize: Size(90, 80),
          ),
          onPressed: onPressed,
          child: Text(
            title,
            style: TextStyle(
              fontSize: (fSize ?? 24),
              // (fSize==null? 24 : fSize)
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}
