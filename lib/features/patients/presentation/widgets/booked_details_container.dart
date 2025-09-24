import 'package:flutter/material.dart';

class BookedDetailsContainer extends StatelessWidget {
  const BookedDetailsContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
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
        children: [
          Row(
            children: [
              const Icon(
                Icons.calendar_today,
                size: 14,
                color: Color.fromARGB(255, 235, 109, 100),
              ),
              const SizedBox(width: 4),
              Text(
                "31/09/2025",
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
                "Jithesh",
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
          const Divider(height: 16, color: Colors.grey),
          Row(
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
        ],
      ),
    );
  }
}
