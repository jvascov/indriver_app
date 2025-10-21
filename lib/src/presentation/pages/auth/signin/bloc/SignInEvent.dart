abstract class SignInEvent {}

class SigninInitEvent extends SignInEvent {}

class EmailChanged extends SignInEvent {
  final String email;

  EmailChanged({required this.email});
}

class PasswordChanged extends SignInEvent {
  final String password;

  PasswordChanged({required this.password});
}

class FormSubmit extends SignInEvent {}
