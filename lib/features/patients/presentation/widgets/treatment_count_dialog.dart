import 'package:flutter/material.dart';
import 'package:patients_management/features/patients/presentation/provider/treatment_provider.dart';
import 'package:provider/provider.dart';

class TreatmentCountDialog extends StatefulWidget {
  const TreatmentCountDialog({super.key});

  @override
  State<TreatmentCountDialog> createState() => _TreatmentCountDialogState();
}

class _TreatmentCountDialogState extends State<TreatmentCountDialog> {
  int maleCount = 0;
  int femaleCount = 0;
  int? selectedTreatmentId; // stores the treatment.id

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TreatmentProvider>(context, listen: false);

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              const Text(
                "Choose Treatment",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // Dropdown built from provider.treatments
              Consumer<TreatmentProvider>(
                builder: (context, prov, _) {
                  return DropdownButtonFormField<int>(
                    value: selectedTreatmentId,
                    decoration: InputDecoration(
                      labelText: "Choose Preferred Treatment",
                      labelStyle: const TextStyle(fontSize: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    items:
                        prov.treatments.map((t) {
                          final name = t.name ?? '';
                          return DropdownMenuItem<int>(
                            value: t.id,
                            child: SizedBox(
                              width:
                                  220, // keep dropdown items constrained so long names ellipsize
                              child: Text(
                                name,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                            ),
                          );
                        }).toList(),
                    onChanged: (int? id) {
                      setState(() => selectedTreatmentId = id);
                    },
                  );
                },
              ),
              const SizedBox(height: 16),

              const Text(
                "Add Patients",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),

              _buildCounterRow(
                context,
                "Male",
                maleCount,
                () => setState(() => maleCount++),
                () => setState(
                  () => maleCount = (maleCount > 0 ? maleCount - 1 : 0),
                ),
                width: 35,
              ),
              const SizedBox(height: 12),

              _buildCounterRow(
                context,
                "Female",
                femaleCount,
                () => setState(() => femaleCount++),
                () => setState(
                  () => femaleCount = (femaleCount > 0 ? femaleCount - 1 : 0),
                ),
              ),
              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    _onSave(context, provider);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF006837),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text("Save", style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCounterRow(
    BuildContext context,
    String label,
    int count,
    VoidCallback onIncrement,
    VoidCallback onDecrement, {
    double width = 16,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(label),
        ),
        SizedBox(width: width),
        GestureDetector(
          onTap: onDecrement,
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFF006837),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.remove, color: Colors.white),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          width: 40,
          alignment: Alignment.center,
          child: Text(
            "$count",
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: onIncrement,
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFF006837),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.add, color: Colors.white),
          ),
        ),
      ],
    );
  }

  void _onSave(BuildContext context, TreatmentProvider provider) {
    if (selectedTreatmentId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please choose a treatment')),
      );
      return;
    }

    if (maleCount + femaleCount == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add at least one patient')),
      );
      return;
    }

    final treatment = provider.treatments.firstWhere(
      (t) => t.id == selectedTreatmentId,
      orElse: () => throw Exception('Selected treatment missing'),
    );

    provider.addOrUpdateSelectedTreatment(
      treatment,
      male: maleCount,
      female: femaleCount,
    );

    Navigator.of(context).pop(); // dismiss dialog
  }
}

/// Helper to show the dialog
Future<void> showTreatmentCountDialog(BuildContext context) {
  return showDialog(
    context: context,
    builder: (context) => const TreatmentCountDialog(),
  );
}
