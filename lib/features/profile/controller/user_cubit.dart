import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:news_app/core/datasource/local_data/shared_prefs.dart';
import 'package:news_app/core/models/user_model.dart';
import 'package:news_app/features/profile/controller/user_state.dart';
import 'package:path_provider/path_provider.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit() : super(UserInitial());

  final ImagePicker _picker = ImagePicker();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  final loginEmailController = TextEditingController();
  final loginPasswordController = TextEditingController();

  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> registerFormKey = GlobalKey<FormState>();

  final RegExp emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]+$');
  final RegExp passwordRegex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&]).{8,}$');

  bool isSimplePasswordValid(String password) {
    return password.trim().length >= 6;
  }

  void togglePasswordVisibility() {
    if (state is UserLoaded) {
      final s = state as UserLoaded;
      emit(s.copyWith(isPasswordVisible: !s.isPasswordVisible));
    }
  }

  void toggleConfirmPasswordVisibility() {
    if (state is UserLoaded) {
      final s = state as UserLoaded;
      emit(s.copyWith(isConfirmPasswordVisible: !s.isConfirmPasswordVisible));
    }
  }

  void toggleLoginPasswordVisibility() {
    if (state is UserLoaded) {
      final s = state as UserLoaded;
      emit(s.copyWith(isLoginPasswordVisible: !s.isLoginPasswordVisible));
    }
  }

  Future<void> checkLoginStatus() async {
    final user = PrefsService().getUser();
    if (user != null) {
      emit(
        UserLoaded(
          userName: user.name,
          email: user.email,
          imagePath: user.profileImagePath,
          country: user.countryName,
          countryCode: user.countryCode,
          isLoggedIn: true,
        ),
      );
    } else {
      emit(UserLoaded(isLoggedIn: false));
    }
  }

  Future<void> loadProfileData() async {
    final user = PrefsService().getUser();
    if (user != null) {
      emit(
        UserLoaded(
          userName: user.name,
          email: user.email,
          imagePath: user.profileImagePath,
          country: user.countryName,
          countryCode: user.countryCode,
          isLoggedIn: true,
        ),
      );
    } else {
      emit(UserLoaded(isLoggedIn: false));
    }
  }

  bool validateLogin() {
    return loginFormKey.currentState?.validate() ?? false;
  }

  bool validateRegister() {
    return registerFormKey.currentState?.validate() ?? false;
  }

  Future<void> registerUser() async {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    if (name.isEmpty || email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      emit(UserError('Please fill all fields'));
      return;
    }

    if (password != confirmPassword) {
      emit(UserError('Passwords do not match'));
      return;
    }

    if (state is UserLoaded) {
      final s = state as UserLoaded;
      final user = UserModel(
        name: name,
        email: email,
        password: password,
        countryName: s.country,
        countryCode: s.countryCode,
        profileImagePath: s.imagePath,
      );

      await PrefsService().saveUser(user);
      await checkLoginStatus();
    }
  }

  Future<void> loginUser() async {
    final user = PrefsService().getUser();
    if (user == null) {
      emit(UserError('No user found'));
      return;
    }
  
    final enteredEmail = loginEmailController.text.trim();
    final enteredPassword = loginPasswordController.text.trim();
  
    if (user.email == enteredEmail && user.password == enteredPassword) {
      final newState = UserLoaded(
        isLoggedIn: true,
        userName: user.name,
        email: user.email,
        imagePath: user.profileImagePath,
        country: user.countryName,
        countryCode: user.countryCode,
      );
      emit(newState);
    } else {
      emit(UserError('Invalid credentials'));
    }
  }

  Future<void> updateProfile({required String name, required String email}) async {
    final user = PrefsService().getUser();
    if (user != null) {
      final updatedUser = user.copyWith(name: name, email: email);
      await PrefsService().saveUser(updatedUser);

      await checkLoginStatus();
    }
  }

  Future<void> pickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        imageQuality: 75,
        maxWidth: 800,
        maxHeight: 800,
      );

      if (pickedFile == null) return;

      final savedImage = await _saveImageToAppDir(pickedFile);
      final newImagePath = savedImage.path;

      final currentUser = PrefsService().getUser();
      if (currentUser != null) {
        final updatedUser = currentUser.copyWith(profileImagePath: newImagePath);
        await PrefsService().saveUser(updatedUser);
      }

      if (state is UserLoaded) {
        emit((state as UserLoaded).copyWith(imagePath: newImagePath));
      }
    } catch (e) {
      debugPrint('❌ Error in pickImage: $e');
    }
  }

  Future<File> _saveImageToAppDir(XFile image) async {
    final appDir = await getApplicationDocumentsDirectory();
    final fileName = 'profile_${DateTime.now().millisecondsSinceEpoch}.jpg';
    final savedFile = File('${appDir.path}/$fileName');

    final sourceFile = File(image.path);
    await sourceFile.copy(savedFile.path);

    if (await sourceFile.exists()) {
      await sourceFile.delete();
    }

    return savedFile;
  }

  Future<void> selectCountry(String countryName, String countryCode) async {
    final user = PrefsService().getUser();
    if (user != null) {
      await PrefsService().saveUser(user.copyWith(countryName: countryName, countryCode: countryCode));
    }

    if (state is UserLoaded) {
      emit((state as UserLoaded).copyWith(country: countryName, countryCode: countryCode));
    }
  }

  Future<void> logout() async {
    await PrefsService().deleteUser();
    clearAllFields();
    emit(UserLoaded(isLoggedIn: false));
  }

  void clearLoginFields() {
    loginEmailController.clear();
    loginPasswordController.clear();
  }

  void clearRegisterFields() {
    nameController.clear();
    emailController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
  }

  void clearAllFields() {
    clearLoginFields();
    clearRegisterFields();
  }

  @override
  Future<void> close() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    loginEmailController.dispose();
    loginPasswordController.dispose();
    return super.close();
  }
}
