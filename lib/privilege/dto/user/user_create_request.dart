class UserCreateRequest {
  String? firstname;
  String? lastname;
  String? email;
  String? phone;

  UserCreateRequest({
    required this.firstname,
    required this.lastname,
    required this.email,
    this.phone,
  });

  factory UserCreateRequest.fromJson(Map<String, dynamic> json) {
    return UserCreateRequest(
      firstname: json["firstname"],
      lastname: json["listname"],
      email: json["email"],
      phone: json["phone"],
    );
  }
}
