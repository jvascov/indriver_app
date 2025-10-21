import 'package:flutter/material.dart';
import 'package:flutter_indriver/src/presentation/widgets/CustomBottom.dart';
import 'package:flutter_indriver/src/presentation/widgets/CustomTextFieldOutlined.dart';

class SignUpContent extends StatelessWidget {
  const SignUpContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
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
              _rotatedTextSignIn(context),
              SizedBox(height: MediaQuery.of(context).size.height * 0.10),
              _rotatedTextSignUp(),
              SizedBox(height: MediaQuery.of(context).size.height * 0.100),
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
          child: SingleChildScrollView(
            child: Stack(
              alignment: Alignment.center,
              children: [
                _imageBackgroundCard(context),
                Column(
                  children: [
                    _imageCard(),
                    CustomTextFieldOutlined(
                      text: 'Name',
                      icon: Icons.person_outline,
                      margin: const EdgeInsets.only(
                        top: 50,
                        left: 35,
                        right: 35,
                      ),
                    ),
                    CustomTextFieldOutlined(
                      text: 'LastName',
                      icon: Icons.person_outline,
                      margin: const EdgeInsets.only(
                        top: 20,
                        left: 35,
                        right: 35,
                      ),
                    ),
                    CustomTextFieldOutlined(
                      text: 'Email',
                      icon: Icons.email_outlined,
                      margin: const EdgeInsets.only(
                        top: 20,
                        left: 35,
                        right: 35,
                      ),
                    ),
                    CustomTextFieldOutlined(
                      text: 'Password',
                      icon: Icons.password,
                      margin: const EdgeInsets.only(
                        top: 20,
                        left: 35,
                        right: 35,
                      ),
                    ),
                    CustomTextFieldOutlined(
                      text: 'Confirm Password',
                      icon: Icons.password,
                      margin: const EdgeInsets.only(
                        top: 20,
                        left: 35,
                        right: 35,
                      ),
                    ),
                    CustomBottom(
                      text: 'Sign Up',
                      margin: const EdgeInsets.only(
                        top: 60,
                        left: 35,
                        right: 35,
                      ),
                      onPressed: () {},
                    ),
                    const SizedBox(height: 25),
                    _separatorOr(),
                    _textAlreadyHaveAccount(context),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _rotatedTextSignIn(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, 'signIn');
      },
      child: const RotatedBox(
        quarterTurns: 1,
        child: Text(
          'SignIn',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _rotatedTextSignUp() {
    return const RotatedBox(
      quarterTurns: 1,
      child: Text(
        'SignUp',
        style: TextStyle(
          color: Colors.white,
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _imageBackgroundCard(BuildContext context) {
    return Container(
      alignment: Alignment.bottomCenter,
      // margin: const EdgeInsets.only(bottom: 100),
      child: Image.asset(
        'assets/img/destination.png',
        height: MediaQuery.of(context).size.height * 0.4,
        width: MediaQuery.of(context).size.width * 0.6,
        opacity: const AlwaysStoppedAnimation(0.2),
      ),
    );
  }

  Widget _imageCard() {
    return Container(
      alignment: Alignment.center,
      margin: const EdgeInsets.only(top: 80),
      child: Image.asset('assets/img/delivery.png', height: 120, width: 120),
    );
  }

  Widget _separatorOr() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 25,
          height: 1,
          color: Colors.white,
          margin: const EdgeInsets.only(right: 5),
        ),
        const Text('or', style: TextStyle(color: Colors.white, fontSize: 16)),
        Container(
          width: 25,
          height: 1,
          color: Colors.white,
          margin: const EdgeInsets.only(left: 5),
        ),
      ],
    );
  }

  Widget _textAlreadyHaveAccount(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Already have an account?',
          style: TextStyle(color: Colors.white, fontSize: 17),
        ),
        const SizedBox(width: 7),
        GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, 'signIn');
          },
          child: const Text(
            'Sign In',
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
}
