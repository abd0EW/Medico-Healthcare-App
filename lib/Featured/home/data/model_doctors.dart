import 'package:equatable/equatable.dart';

class DoctorModel extends Equatable {
  final String? idDoctor; // uuid في الصورة
  final String name; // text في الصورة
  final String image; // text في الصورة
  final String specialty; // text في الصورة
  final int price; // int2 في الصورة
  final int? experienceYears;
  final String rating;

  DoctorModel({
    this.idDoctor,
    required this.name,
    required this.image,
    required this.specialty,
    required this.price,
    required this.rating,
    this.experienceYears,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      rating: json["rating"],
      idDoctor: json['id_doctor'],
      name: json['name'] ?? '',
      image: json['image'] ?? '',
      specialty: json['specialty'] ?? '',
      price: json['price'] ?? 0,
      experienceYears: json['experience_years'],
    );
  }

  Map<String, dynamic> tojson() {
    return {
      'name': name,
      'image': image,
      'specialty': specialty,
      'price': price,
      'experience_years': experienceYears,
      "rating": rating,
      "id_doctor": idDoctor,
    };
  }

  @override
  List<Object?> get props => [
    name,
    image,
    specialty,
    price,
    experienceYears,
    rating,
    idDoctor,
  ];
}
