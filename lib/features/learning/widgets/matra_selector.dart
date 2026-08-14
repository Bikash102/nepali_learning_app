import 'package:flutter/material.dart';

class MatraSelector extends StatelessWidget {
  const MatraSelector({
    super.key,
    required this.forms,
    required this.onSelect,
  });

  final List<String> forms;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: forms.map((form) {
        return GestureDetector(
          onTap: () => onSelect(form),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.deepPurple.shade50,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(form, style: const TextStyle(fontWeight: FontWeight.w700)),
          ),
        );
      }).toList(),
    );
  }
}
