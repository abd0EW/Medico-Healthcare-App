class UserModel {
  final String id; // ده الـ UUID اللي هييجي من Supabase Auth
  final String email;
  final String? name;
  final String? type; // 'doctor' or 'patient'

  UserModel({required this.id, required this.email, this.name, this.type});

  // تحويل البيانات من Supabase (Map) إلى Object
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      email: json['email'],
      name: json['name'],
      type: json['type'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'email': email, 'name': name, 'type': type};
  }
}
