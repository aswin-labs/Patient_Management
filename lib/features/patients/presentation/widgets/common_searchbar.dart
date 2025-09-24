import 'package:flutter/material.dart';
import 'package:patients_management/core/utils/responsive.dart';

class CommonSearchbar extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;

  const CommonSearchbar({
    super.key,
    required this.controller,
    this.hintText = "Search...",
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: Responsive.width * 65,
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(fontSize: 12),
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          suffixIcon:
              controller.text.isNotEmpty
                  ? IconButton(
                    icon: const Icon(Icons.close, color: Colors.grey),
                    onPressed: () => controller.clear(),
                  )
                  : null,
          filled: false, // no fill color
          contentPadding: const EdgeInsets.symmetric(
            vertical: 0,
            horizontal: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.grey), // grey border
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.grey), // grey border
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.grey), // grey border
          ),
        ),
      ),
    );
  }
}
