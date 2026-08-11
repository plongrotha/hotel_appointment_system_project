class UserDto {
  final String? id;
  final String? fullname;
  final String? email;

  UserDto({required this.id, required this.fullname, required this.email});

  Map<String, dynamic> toJson() {
    return {'id': id, 'fullname': fullname, 'email': email};
  }
}
