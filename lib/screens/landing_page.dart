import 'package:flutter/material.dart';
import 'package:flutter_shoppe_ui_sample/screens/register_page.dart';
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
        _buildBrandName(),
        const SizedBox(height: 20),
        _buildBrandMessage(),
      ],
    );
  }

  Widget _buildLogo() {
    final radius = MediaQuery.of(context).size.width * 0.4;

    return Card(
      shape: CircleBorder(),
      elevation: 4,
      color: Theme.of(context).colorScheme.surface,
      child: Container(
        width: radius,
        height: radius,
        padding: EdgeInsets.all(kPaddingXLarge),
        child: Image.asset('assets/images/logo.png', fit: BoxFit.contain),
      ),
    );
  }

  Widget _buildBrandName() {
    return Text(
      'Shoppe',
      style: Theme.of(
        context,
      ).textTheme.displayMedium!.copyWith(fontWeight: FontWeight.bold),
    );
  }

  Widget _buildBrandMessage() {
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
        ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w300),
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
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => RegisterPage()),
    );
  }

  void _onLoginPressed() {
    print("Login button pressed");
  }
}
