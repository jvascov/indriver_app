import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';

class SignInState extends Equatable {
  final GlobalKey<FormState>? formKey;
  final String email;
  final String password;

  const SignInState({this.formKey, this.email = '', this.password = ''});

  SignInState copyWith({
    String? email,
    String? password,
    GlobalKey<FormState>? formKey,
  }) {
    return SignInState(
      email: email ?? this.email,
      password: password ?? this.password,
      formKey: formKey,
    );
  }

  @override
  List<Object?> get props => [email, password];
}
