import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_indriver/src/presentation/pages/auth/signin/bloc/SignInEvent.dart';
import 'package:flutter_indriver/src/presentation/pages/auth/signin/bloc/SignInState.dart';

class SignInBloc extends Bloc<SignInEvent, SignInState> {
  final formKey = GlobalKey<FormState>();

  SignInBloc() : super(const SignInState()) {
    on<SigninInitEvent>((event, emit) {
      emit(state.copyWith(formKey: formKey));
    });

    on<EmailChanged>((event, emit) {
      emit(state.copyWith(email: event.email, formKey: formKey));
    });

    on<PasswordChanged>((event, emit) {
      emit(state.copyWith(password: event.password, formKey: formKey));
    });

    on<FormSubmit>((event, emit) {
      print(
        'Form Submitted with Email: ${state.email}, Password: ${state.password}',
      );
    });
  }
}
