class UserUpdateRequest {
  final String? firstname;
  final String? lastname;
  final String? email;
  final String? phone;

  UserUpdateRequest({this.firstname, this.lastname, this.email, this.phone});

  factory UserUpdateRequest.fromJson(Map<String, dynamic> json) {
    return UserUpdateRequest(
      firstname: json['firstname'],
      lastname: json['lastname'],
      email: json['email'],
      phone: json['phone'],
    );
  }
}
