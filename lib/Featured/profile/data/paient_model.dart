import 'dart:convert';

import 'package:equatable/equatable.dart';

class PatientModel extends Equatable {
  final String? id_patient;
  final String? fullName;
  final String? phoneNumber;
  final String? gender;
  final String? createdAt;
  final String? email;
  final String? password;

  String? image;

  PatientModel({
    this.id_patient,
    this.fullName,
    this.phoneNumber,
    this.gender,
    this.createdAt,
    this.email,
    this.password,
    this.image,
  });

  factory PatientModel.fromJson(Map<String, dynamic> json) {
    return PatientModel(
      id_patient: json['id_patient'],
      fullName: json['full_name'] ?? '',
      phoneNumber: json['phone_number'] ?? '',
      gender: json['gender'] ?? 'male',
      createdAt: json['created_at'],
      email: json["email"],
      password: json["password"],
      image: json["image"],
    );
  }
  PatientModel copyWith({String? id_patient}) {
    return PatientModel(
      id_patient: id_patient ?? this.id_patient,
      fullName: this.fullName,
      phoneNumber: this.phoneNumber,
      gender: this.gender,
      email: this.email,
      password: this.password,
      image: this.image,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'full_name': fullName,
      'phone_number': phoneNumber,
      'gender': gender,

      "email": email,
      "password": password,
      "image": image,
    };
  }

  @override
  List<Object?> get props => [
    fullName,
    phoneNumber,
    gender,
    id_patient,
    email,
    password,
    image,
  ];
}
