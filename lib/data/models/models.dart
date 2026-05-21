class UserModel {
  String username;
  String fullName;
  String email;
  String phone;
  String password;
  String? profileUrl;

  UserModel({
    required this.username,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.password,
    this.profileUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      username: json['username'],
      fullName: json['fullName'],
      email: json['email'],
      phone: json['phone'],
      password: json['password'],
      profileUrl: json['profileUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'password': password,
      'profileUrl': profileUrl,
    };
  }
}
