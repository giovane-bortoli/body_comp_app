import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String? labelText;
  final TextEditingController? controller;
  final bool? isDisabled;

  const CustomTextField({super.key, this.labelText, this.controller, this.isDisabled});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      enabled: isDisabled == true ? false : true,
      decoration: InputDecoration(labelText: labelText, border: const OutlineInputBorder()),
    );
  }
}
