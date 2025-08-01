import 'package:flutter/material.dart';
import 'package:flutter_shoppe_ui_sample/theme/dimensions.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: kPaddingXLarge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _buildBrandingContent()),
              _buildSignupButton(),
              _buildLoginButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBrandingContent() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _buildLogo(),
        const SizedBox(height: 20),
        _buildAppName(),
        const SizedBox(height: 20),
        _buildWelcomeMessage(),
      ],
    );
  }

  Widget _buildLogo() {
    return CircleAvatar(child: Icon(Icons.shopping_bag));
  }

  Widget _buildAppName() {
    return Text(
      'Shoppe',
      style: Theme.of(
        context,
      ).textTheme.displayMedium!.copyWith(fontWeight: FontWeight.bold),
    );
  }

  Widget _buildWelcomeMessage() {
    return Text(
      'Beautifully Crafted for Your Online Store',
      textAlign: TextAlign.center,
      style: Theme.of(
        context,
      ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w300),
    );
  }

  Widget _buildSignupButton() {
    return ElevatedButton(
      onPressed: _onSignupPressed,
      style: ElevatedButton.styleFrom(
        textStyle: Theme.of(
          context,
        ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w300),
      ),
      child: Text("Let's get started"),
    );
  }

  Widget _buildLoginButton() {
    return TextButton(
      onPressed: _onLoginPressed,
      style: TextButton.styleFrom(
        textStyle: Theme.of(
          context,
        ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w300),
      ),
      child: Text("Already have an account? Login"),
    );
  }

  void _onSignupPressed() {
    print("Signup button pressed");
  }

  void _onLoginPressed() {
    print("Login button pressed");
  }
}
