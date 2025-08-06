import 'package:flutter/material.dart';
import 'package:flutter_shoppe_ui_sample/screens/home_page.dart';
import 'package:flutter_shoppe_ui_sample/theme/dimensions.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/images/bubble_2.png', fit: BoxFit.cover),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: kPaddingLarge),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTitle(),
                  const SizedBox(height: kPaddingLarge),
                  _buildWelcomeMessage(),
                  const SizedBox(height: kPaddingLarge),
                  _buildForm(),
                  const SizedBox(height: kPaddingLarge),
                  _buildLoginButton(),
                  const SizedBox(height: kPaddingMedium),
                  _buildCancelButton(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      "Login",
      style: Theme.of(
        context,
      ).textTheme.displayLarge!.copyWith(fontWeight: FontWeight.w600),
    );
  }

  Widget _buildWelcomeMessage() {
    return Text(
      "Good to see you back!",
      style: Theme.of(context).textTheme.titleLarge,
    );
  }

  Widget _buildForm() {
    return Form(
      key: _formKey,
      child: TextFormField(
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Email is required';
          }

          if (!_emailRegex.hasMatch(value)) {
            return 'Invalid email address';
          }

          return null;
        },
        decoration: InputDecoration(labelText: 'Email'),
        keyboardType: TextInputType.emailAddress,
      ),
    );
  }

  Widget _buildLoginButton() {
    return ElevatedButton(
      onPressed: _onLoginPressed,
      style: ElevatedButton.styleFrom(
        textStyle: Theme.of(
          context,
        ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w600),
      ),
      child: Text("Next"),
    );
  }

  Widget _buildCancelButton() {
    return TextButton(onPressed: _onCancelPressed, child: Text("Cancel"));
  }

  void _onLoginPressed() {
    if (_formKey.currentState!.validate()) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    }
  }

  void _onCancelPressed() {
    Navigator.pop(context);
  }
}
