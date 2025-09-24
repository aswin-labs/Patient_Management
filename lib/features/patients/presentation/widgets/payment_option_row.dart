import 'package:flutter/material.dart';
import 'package:patients_management/features/patients/presentation/provider/payment_provider.dart';
import 'package:provider/provider.dart';

class PaymentOptionRow extends StatelessWidget {
  const PaymentOptionRow({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> options = ["Cash", "Card", "UPI"];

    final paymentProvider = Provider.of<PaymentProvider>(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children:
          options.map((option) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Radio<String>(
                  value: option,
                  groupValue: paymentProvider.selectedPayment,
                  onChanged: (value) {
                    if (value != null) paymentProvider.selectPayment(value);
                  },
                  activeColor: Colors.green,
                ),
                Text(option),
              ],
            );
          }).toList(),
    );
  }
}
