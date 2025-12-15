import 'package:flutter/material.dart';

class CustomDropDown extends StatelessWidget {
  final String label;
  final String? value;
  final Function(String?) onSelect;
  final List<String> items;

  const CustomDropDown({
    super.key,
    required this.label,
    required this.value,
    required this.onSelect,
    this.items = const ["Site A", "Site B"],
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(10),
      ),
      child: DropdownButton<String>(
        dropdownColor: Colors.black,
        underline: const SizedBox(),
        isExpanded: true,
        value: value,
        hint: Text(label, style: const TextStyle(color: Colors.white60)),
        icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white),
        items: items
            .map((v) => DropdownMenuItem(
          value: v,
          child: Text(
            v,
            style: const TextStyle(color: Colors.white),
          ),
        ))
            .toList(),
        onChanged: onSelect,
      ),
    );
  }
}