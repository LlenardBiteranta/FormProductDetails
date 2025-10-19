import 'package:flutter/material.dart';

class CategoryRadioGroup extends StatelessWidget {
  final String selectedCategory;
  final Function(String?) onChanged;

  const CategoryRadioGroup({
    super.key,
    required this.selectedCategory,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Category', style: TextStyle(fontWeight: FontWeight.bold)),
        RadioListTile(
          title: const Text('Electronics'),
          value: 'Electronics',
          groupValue: selectedCategory,
          onChanged: onChanged,
        ),
        RadioListTile(
          title: const Text('Furniture'),
          value: 'Furniture',
          groupValue: selectedCategory,
          onChanged: onChanged,
        ),
        RadioListTile(
          title: const Text('Clothing'),
          value: 'Clothing',
          groupValue: selectedCategory,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
