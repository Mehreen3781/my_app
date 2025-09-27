import 'package:flutter/material.dart';

class CustomBtn extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;

  const CustomBtn({super.key, required this.label, required this.onPressed});

  @override
  State<CustomBtn> createState() => _CustomBtnState();
}

class _CustomBtnState extends State<CustomBtn> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
      onPressed: () {},
      child: Text(
        widget.label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
