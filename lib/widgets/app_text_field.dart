import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.icon,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
    this.maxLines = 1,
    this.suffixIcon,
  });

  final TextEditingController controller;
  final String label;
  final IconData icon;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool obscureText;
  final int maxLines;
  final Widget? suffixIcon;

  static const primaryColor =
      Color.fromRGBO(213, 113, 91, 1);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      obscureText: obscureText,
      maxLines: obscureText ? 1 : maxLines,

      style: GoogleFonts.beVietnamPro(
        fontSize: 17,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),

      decoration: InputDecoration(
        hintText: label,

        hintStyle: GoogleFonts.beVietnamPro(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),

        prefixIcon: Icon(
          icon,
          color: Colors.black38,
        ),

        suffixIcon: suffixIcon,

        filled: true,
        fillColor: Colors.white,

        contentPadding:
            const EdgeInsets.symmetric(
          vertical: 24,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(22),

          borderSide: BorderSide(
            color: Colors.grey.shade400,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(22),

          borderSide: const BorderSide(
            color: primaryColor,
          ),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(22),

          borderSide: const BorderSide(
            color: Colors.red,
          ),
        ),

        focusedErrorBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(22),

          borderSide: const BorderSide(
            color: Colors.red,
          ),
        ),
      ),
    );
  }
}