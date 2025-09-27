// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
// ignore: unused_import
import 'package:my_app/login.dart';

class customTextField extends StatefulWidget {
  final String label;
  final Color labelColor;
  final TextEditingController controller; // 👈 yeh add karo
  final bool isPassword;

  const customTextField({
    super.key,
    required this.label,
    required this.labelColor,
    required this.controller, // 👈 yeh bhi add karo
    this.isPassword = false,
  });

  @override
  State<customTextField> createState() => _customTextFieldState();
}

class _customTextFieldState extends State<customTextField> {
  bool _obscure = true;
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      obscureText: widget.isPassword ? _obscure : false,
      style: TextStyle(color: widget.labelColor),
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        label: Text(
          widget.label,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(
                  _obscure ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: () {
                  setState(() {
                    _obscure = !_obscure;
                  });
                },
              )
            : null,
      ),
    );
  }
}
