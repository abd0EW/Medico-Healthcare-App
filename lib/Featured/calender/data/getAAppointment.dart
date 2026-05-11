import 'package:equatable/equatable.dart';

class Getaappointment extends Equatable {
  final String? id;
  final String? createdAt;
  final String? notes;
  final String? slotsId;
  final String? patientId;
  final String? doctorId;
  final int? dayOfWeek;
  final Doctor? doctor;
  final Slot? slot;

  Getaappointment({
    this.id,
    this.createdAt,
    this.notes,
    this.slotsId,
    this.patientId,
    this.doctorId,
    this.dayOfWeek,
    this.doctor,
    this.slot,
  });

  factory Getaappointment.fromJson(Map<String, dynamic> json) {
    return Getaappointment(
      id: json['id'],
      createdAt: json['created_at'],
      notes: json['notes'],
      slotsId: json['slots_id'],
      patientId: json['patient_id'],
      doctorId:
          json['docotr_id'], // لاحظ الخطأ الإملائي في الـ API الخاص بك "docotr"
      dayOfWeek: json['day_of_week'],
      doctor: json['doctors'] != null ? Doctor.fromJson(json['doctors']) : null,
      slot: json['slots'] != null ? Slot.fromJson(json['slots']) : null,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'created_at': createdAt,
      'notes': notes,
      'slots_id': slotsId,
      'patient_id': patientId,
      'docotr_id': doctorId, // التزاماً بنفس الخطأ الإملائي في الـ API الخاص بك
      'day_of_week': dayOfWeek,
      'doctors': doctor?.toJson(), // استدعاء toJson الخاص بالدكتور
      'slots': slot?.toJson(), // استدعاء toJson الخاص بالفترة
    };
  }

  @override
  // TODO: implement props
  List<Object?> get props => [
    id,
    createdAt,
    notes,
    slot,
    slotsId,
    patientId,
    doctor,
    doctorId,
    dayOfWeek,
  ];
}

class Doctor {
  final String? name;
  final String? image;
  final String? idDoctor;
  final String? specialty;

  Doctor({this.name, this.image, this.idDoctor, this.specialty});

  factory Doctor.fromJson(Map<String, dynamic> json) {
    return Doctor(
      name: json['name'],
      image: json['image'],
      idDoctor: json['id_doctor'],
      specialty: json['specialty'],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'image': image,
      'id_doctor': idDoctor,
      'specialty': specialty,
    };
  }
}

class Slot {
  final String? id;
  final String? startTime;
  final String? endTime;
  final String? dayName;

  Slot({this.id, this.startTime, this.endTime, this.dayName});

  factory Slot.fromJson(Map<String, dynamic> json) {
    return Slot(
      id: json['id'],
      startTime: json['start_time'],
      endTime: json['end_time'],
      dayName: json['Doctor_Availability']?['day_of_week'],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'start_time': startTime,
      'end_time': endTime,
      'Doctor_Availability': {'day_of_week': dayName},
    };
  }
}
