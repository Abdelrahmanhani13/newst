class UserModel {
  final String name;
  final String? email;
  final String? password;
  final String? countryName;
  final String? countryCode;
  final String? profileImagePath;

  final String? accessToken;
  final String? refreshToken;

  UserModel({
    required this.name,
    this.email,
    this.password,
    this.countryName,
    this.countryCode,
    this.profileImagePath,
    this.accessToken,
    this.refreshToken,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] ?? '',
      email: json['email'],
      password: json['password'],
      countryName: json['countryName'],
      countryCode: json['countryCode'],
      profileImagePath: json['profileImagePath'],
    );
  }

  factory UserModel.fromAuthJson(Map<String, dynamic> json, String userName) {
    return UserModel(name: userName, accessToken: json['accessToken'], refreshToken: json['refreshToken']);
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'password': password,
      'countryName': countryName,
      'countryCode': countryCode,
      'profileImagePath': profileImagePath,
    };
  }

  UserModel copyWith({
    String? name,
    String? email,
    String? password,
    String? countryName,
    String? countryCode,
    String? profileImagePath,
  }) {
    return UserModel(
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      countryName: countryName ?? this.countryName,
      countryCode: countryCode ?? this.countryCode,
      profileImagePath: profileImagePath ?? this.profileImagePath,
    );
  }
}
