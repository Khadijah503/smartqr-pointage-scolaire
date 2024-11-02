import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomFormField extends StatelessWidget {
  final String hintText;
  final bool obstext;
  final String? Function(String?)? validator;
  final TextInputType keyboardType; // New parameter

  const CustomFormField({
    super.key,
    required this.hintText,
    this.obstext = false,
    this.validator,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.all(13.0),
        hintText: hintText,
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(width: 1),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide:
              BorderSide(width: 1, color: Color.fromARGB(255, 173, 115, 33)),
        ),
        errorBorder: const OutlineInputBorder(
            borderSide: BorderSide(width: 1.4, color: Colors.red)),
        focusedErrorBorder: const OutlineInputBorder(
            borderSide: BorderSide(width: 1, color: Colors.red)),
      ),
      obscureText: obstext,
      validator: validator,
      keyboardType: keyboardType,
      maxLengthEnforcement: MaxLengthEnforcement.none,
    );
  }
}
