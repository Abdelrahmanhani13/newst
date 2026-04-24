abstract class UserState {}

class UserInitial extends UserState {}

class UserLoading extends UserState {}

class UserLoaded extends UserState {
  final String? userName;
  final String? email;
  final String? imagePath;
  final String? country;
  final String? countryCode;
  final bool isLoggedIn;
  final bool isLoginPasswordVisible;
  final bool isPasswordVisible;
  final bool isConfirmPasswordVisible;

  UserLoaded({
    this.userName,
    this.email,
    this.imagePath,
    this.country,
    this.countryCode,
    required this.isLoggedIn,
    this.isLoginPasswordVisible = false,
    this.isPasswordVisible = false,
    this.isConfirmPasswordVisible = false,
  });

  String get countryFlag {
    if (countryCode == null || countryCode!.isEmpty) return '🏳️';
    return countryCode!.toUpperCase().split('').map((char) => String.fromCharCode(char.codeUnitAt(0) + 127397)).join();
  }

  UserLoaded copyWith({
    String? userName,
    String? email,
    String? imagePath,
    String? country,
    String? countryCode,
    bool? isLoggedIn,
    bool? isLoginPasswordVisible,
    bool? isPasswordVisible,
    bool? isConfirmPasswordVisible,
  }) {
    return UserLoaded(
      userName: userName ?? this.userName,
      email: email ?? this.email,
      imagePath: imagePath ?? this.imagePath,
      country: country ?? this.country,
      countryCode: countryCode ?? this.countryCode,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      isLoginPasswordVisible: isLoginPasswordVisible ?? this.isLoginPasswordVisible,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      isConfirmPasswordVisible: isConfirmPasswordVisible ?? this.isConfirmPasswordVisible,
    );
  }
}

class UserError extends UserState {
  final String message;
  UserError(this.message);
}

class UserAuthSuccess extends UserState {}
