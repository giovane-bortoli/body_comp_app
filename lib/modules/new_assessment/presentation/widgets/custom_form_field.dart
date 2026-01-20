import 'package:flutter/material.dart';

class CustomFormField extends StatefulWidget {
  final TextEditingController controller;
  final String labelText;
  final String? helpText;
  final Image? helpImage;
  final bool onlyNumber;
  final bool hasHelp;
  const CustomFormField({
    super.key,
    required this.controller,
    required this.labelText,
    this.helpText,
    this.helpImage,
    this.onlyNumber = false,
    this.hasHelp = true,
  });

  @override
  State<CustomFormField> createState() => _CustomFormFieldState();
}

class _CustomFormFieldState extends State<CustomFormField> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            keyboardType: widget.onlyNumber ? TextInputType.number : TextInputType.text,
            controller: widget.controller,
            decoration: InputDecoration(labelText: widget.labelText, border: const OutlineInputBorder()),
            validator: (value) => value == null || value.isEmpty ? 'Por favor, insira um valor' : null,
            autovalidateMode: AutovalidateMode.onUserInteraction,
          ),
        ),
        widget.hasHelp
            ? IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text(widget.labelText),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (widget.helpImage != null) widget.helpImage!,
                          if (widget.helpText != null)
                            Padding(padding: const EdgeInsets.only(top: 8.0), child: Text(widget.helpText ?? '')),
                        ],
                      ),
                      actions: [TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Fechar'))],
                    ),
                  );
                },
                icon: Icon(Icons.help_outline),
              )
            : SizedBox.shrink(),
      ],
    );
  }
}
