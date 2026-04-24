// part of 'auth_cubit.dart';

// @immutable
// class AuthState extends Equatable {
//   @override
//   final RequestStatusEnums requestStatusEnums;
//   final UserModel? user;
//   final String? errorMessage;

//   const AuthState({this.requestStatusEnums = RequestStatusEnums.loading, this.user, this.errorMessage});

//   AuthState copyWith({RequestStatusEnums? requestStatusEnums, UserModel? user, String? errorMessage}) {
//     return AuthState(
//       requestStatusEnums: requestStatusEnums ?? this.requestStatusEnums,
//       user: user ?? this.user,
//       errorMessage: errorMessage ?? this.errorMessage,
//     );
//   }

//   @override
//   List<Object?> get props => [requestStatusEnums, user, errorMessage];
// }
