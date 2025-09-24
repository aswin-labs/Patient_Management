import 'package:flutter/material.dart';
import 'package:patients_management/core/utils/responsive.dart';

class PatientContainer extends StatelessWidget {
  final int index;
  final String name;
  final String package;
  final String date;
  final String bookedBy;
  final VoidCallback onViewDetails;

  const PatientContainer({
    super.key,
    required this.index,
    required this.name,
    required this.package,
    required this.date,
    required this.bookedBy,
    required this.onViewDetails,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
        color: Color(0xFFF1F1F1),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row: index + name
          Row(
            children: [
              Text(
                '${index + 1}.',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 4),

          // Package text
          Text(
            package,
            style: const TextStyle(color: Colors.green, fontSize: 14),
            overflow: TextOverflow.ellipsis,
          ),

          SizedBox(height: Responsive.height * 1),

          // Date and booked by row
          Row(
            children: [
              const Icon(
                Icons.calendar_today,
                size: 14,
                color: Color.fromARGB(255, 235, 109, 100),
              ),
              const SizedBox(width: 4),
              Text(
                date,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(width: 16),
              const Icon(
                Icons.person,
                size: 14,
                color: Color.fromARGB(255, 235, 109, 100),
              ),
              const SizedBox(width: 4),
              Text(
                bookedBy,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),

          const Divider(height: 16, color: Colors.grey),

          // View details button
          InkWell(
            onTap: onViewDetails,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'View Booking details',
                  style: TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Icon(Icons.arrow_forward_ios, size: 16, color: Colors.green),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
