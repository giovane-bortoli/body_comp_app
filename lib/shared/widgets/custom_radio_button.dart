import 'package:flutter/material.dart';

enum Gender { male, female }

class CustomRadioButton extends StatelessWidget {
  final Gender? selectedGender;
  final ValueChanged<Gender> onChanged;

  const CustomRadioButton({super.key, required this.selectedGender, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<Gender>(
      segments: const [
        ButtonSegment(value: Gender.male, label: Text('Homem'), icon: Icon(Icons.male)),
        ButtonSegment(value: Gender.female, label: Text('Mulher'), icon: Icon(Icons.female)),
      ],
      selected: {if (selectedGender != null) selectedGender ?? Gender.male},
      onSelectionChanged: (Set<Gender> selected) {
        onChanged(selected.first);
      },
    );
  }
}
