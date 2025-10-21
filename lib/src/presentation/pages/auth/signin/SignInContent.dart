import 'package:flutter/material.dart';
import 'package:flutter_indriver/src/presentation/pages/auth/signin/bloc/SignInBloc.dart';
import 'package:flutter_indriver/src/presentation/pages/auth/signin/bloc/SignInEvent.dart';
import 'package:flutter_indriver/src/presentation/widgets/CustomBottom.dart';
import 'package:flutter_indriver/src/presentation/widgets/CustomTextField.dart';

class SignInContent extends StatelessWidget {
  SignInBloc? bloc;

  SignInContent(this.bloc);

  @override
  Widget build(BuildContext context) {
    return Form(
      key: bloc?.state.formKey,
      child: Stack(
        children: [
          Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            color: const Color.fromARGB(255, 28, 131, 209),
            padding: const EdgeInsets.only(left: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _rotatedTextSignIn(),
                const SizedBox(height: 50),
                _rotatedTextSignUp(context),
                const SizedBox(height: 100),
              ],
            ),
          ),
          Container(
            height: MediaQuery.of(context).size.height,
            margin: const EdgeInsets.only(left: 60, bottom: 60),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color.fromARGB(255, 12, 38, 145),
                  Color.fromARGB(255, 34, 156, 249),
                ],
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(35),
                bottomLeft: Radius.circular(35),
              ),
            ),
            child: Container(
              margin: const EdgeInsets.only(left: 25, right: 25),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 50),
                    _titleText('Welcome Back!', 28, FontWeight.bold),
                    _titleText(
                      'Please sign in to continue...',
                      22,
                      FontWeight.bold,
                    ),
                    _imageCard(),
                    _titleText('Log in', 20, FontWeight.bold),
                    CustomTextField(
                      text: 'Email',
                      icon: Icons.email_outlined,
                      onChanged: (text) {
                        bloc?.add(EmailChanged(email: text));
                      },
                    ),
                    CustomTextField(
                      text: 'Password',
                      icon: Icons.password,
                      onChanged: (text) {
                        bloc?.add(PasswordChanged(password: text));
                      },
                      margin: const EdgeInsets.only(
                        top: 15,
                        left: 20,
                        right: 20,
                      ),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.2),
                    CustomBottom(
                      text: 'Sign In',
                      color: Colors.blue[50]!,
                      textColor: const Color.fromARGB(255, 8, 8, 8),
                      onPressed: () {
                        bloc?.add(FormSubmit());
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 1,
                          width: 25,
                          color: Colors.grey[100],
                          margin: const EdgeInsets.only(right: 5),
                        ),
                        const Text(
                          'or',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                          ),
                        ),
                        Container(
                          height: 1,
                          width: 25,
                          color: Colors.grey[100],
                          margin: const EdgeInsets.only(left: 5),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    _textDontHaveAccount(context),
                    const SizedBox(height: 50),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _titleText(String text, double fontSize, FontWeight fontWeight) {
    return Text(
      text,
      style: TextStyle(
        color: Colors.white,
        fontSize: fontSize,
        fontWeight: fontWeight,
      ),
    );
  }

  Widget _imageCard() {
    return Container(
      alignment: Alignment.centerRight,
      child: Image.asset('assets/img/car_white.png', width: 150, height: 150),
    );
  }

  Widget _textDontHaveAccount(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Don\'t have an account?',
          style: TextStyle(color: Colors.grey[100], fontSize: 17),
        ),
        const SizedBox(width: 7),
        GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, 'signUp');
          },
          child: const Text(
            'Sign Up',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 17,
            ),
          ),
        ),
      ],
    );
  }

  Widget _rotatedTextSignUp(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, 'signUp');
      },
      child: const RotatedBox(
        quarterTurns: 1,
        child: Text(
          'SignUp',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _rotatedTextSignIn() {
    return const RotatedBox(
      quarterTurns: 1,
      child: Text(
        'SignIn',
        style: TextStyle(
          color: Colors.white,
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
