import 'package:flutter/material.dart';
import 'package:patients_management/core/utils/extensions.dart';

class SelectedTreatmentWidget extends StatelessWidget {
  final String title;
  final int maleCount;
  final int femaleCount;
  final VoidCallback onDeleted;
  const SelectedTreatmentWidget({
    super.key,
    required this.title,
    required this.maleCount,
    required this.femaleCount,
    required this.onDeleted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      // height: Responsive.height * 8,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Color(0xFFF0F0F0),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: context.textTheme.titleMedium,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
              GestureDetector(
                onTap: onDeleted,
                child: Icon(
                  Icons.close,
                  color: const Color.fromARGB(255, 240, 151, 145),
                  size: 24,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Text("Male", style: TextStyle(color: Colors.green)),
              SizedBox(width: 8),

              Container(
                padding: EdgeInsets.symmetric(vertical: 6, horizontal: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey),
                ),
                child: Text(
                  maleCount.toString(),
                  style: TextStyle(color: Colors.green),
                ),
              ),
              SizedBox(width: 16),

              Text("Female", style: TextStyle(color: Colors.green)),
              SizedBox(width: 8),
              Container(
                padding: EdgeInsets.symmetric(vertical: 6, horizontal: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey),
                ),
                child: Text(
                  femaleCount.toString(),
                  style: TextStyle(color: Colors.green),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
