import 'package:flutter/material.dart';

class CustomLoading extends StatelessWidget {
  const CustomLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [CircularProgressIndicator(), SizedBox(height: 16), Text('Carregando...')],
      ),
    );
  }
}
