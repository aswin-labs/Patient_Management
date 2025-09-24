import 'package:flutter/material.dart';
import 'package:patients_management/features/patients/presentation/provider/dropdown_provider.dart';
import 'package:provider/provider.dart';

class CommonDropdown extends StatelessWidget {
  final String dropdownKey;
  final String label;
  final List<String> items;
  final Function(String)? onChanged;

  const CommonDropdown({
    super.key,
    required this.dropdownKey,
    required this.label,
    required this.items,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<DropdownProvider>(
      builder: (context, dropdownProvider, child) {
        final selectedValue =
            dropdownProvider.getSelectedItem(dropdownKey).isNotEmpty
                ? dropdownProvider.getSelectedItem(dropdownKey)
                : null;

        return DropdownButtonFormField<String>(
          value: selectedValue,
          decoration: InputDecoration(
            labelText: label,
            labelStyle: TextStyle(fontSize: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.grey),
            ),
          ),
          icon: const Icon(Icons.arrow_drop_down),
          items:
              items.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: SizedBox(
                    width: 200,
                    child: Text(
                      value,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                );
              }).toList(),
          onChanged: (String? newValue) {
            if (newValue != null) {
              dropdownProvider.setSelectedItem(dropdownKey, newValue);
              if (onChanged != null) {
                onChanged!(newValue);
              }
            }
          },
          dropdownColor: Colors.white,
          style: const TextStyle(color: Colors.black),
          menuMaxHeight: 200,
          borderRadius: BorderRadius.circular(8),
        );
      },
    );
  }
}
