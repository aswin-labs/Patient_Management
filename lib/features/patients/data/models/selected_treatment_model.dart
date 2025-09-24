class SelectedTreatment {
  final int treatmentId;
  final String treatmentName;
  final int maleCount;
  final int femaleCount;

  SelectedTreatment({
    required this.treatmentId,
    required this.treatmentName,
    required this.maleCount,
    required this.femaleCount,
  });

  SelectedTreatment copyWith({int? maleCount, int? femaleCount}) {
    return SelectedTreatment(
      treatmentId: treatmentId,
      treatmentName: treatmentName,
      maleCount: maleCount ?? this.maleCount,
      femaleCount: femaleCount ?? this.femaleCount,
    );
  }
}
