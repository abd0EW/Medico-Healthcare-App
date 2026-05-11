class AppointmentModel {
  final String? id;
  final DateTime? createdAt;
  final String? notes;
  final String slotsId;
  final String patientId;
  final int day_of_week;
  final String docotrId;

  AppointmentModel({
    this.id,
    this.createdAt,
    this.notes,
    required this.slotsId,
    required this.patientId,
    required this.docotrId,
    required this.day_of_week,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      id: json['id'],
      day_of_week: json["day_of_week"],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      notes: json['notes'],
      slotsId: json['slots_id'],
      patientId: json['patient_id'],
      docotrId: json['docotr_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'notes': notes,
      'slots_id': slotsId,
      'patient_id': patientId,
      'docotr_id': docotrId,
      "day_of_week": day_of_week,
      // الـ created_at السيرفر بيحطه تلقائي فمش لازم نبعته
    };
  }
}
