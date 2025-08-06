import 'package:flutter/material.dart';
import 'package:flutter_shoppe_ui_sample/screens/home_page.dart';
import 'package:flutter_shoppe_ui_sample/theme/dimensions.dart';
import 'package:flutter_shoppe_ui_sample/widgets/phone_number_field.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenHeight = MediaQuery.of(context).size.height;
    final halfHeight = screenSize.height / 2;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildTitleAndProfileImage(halfHeight, screenHeight),
            _buildFormAndButtons(halfHeight),
          ],
        ),
      ),
    );
  }

  Widget _buildTitleAndProfileImage(double halfHeight, double screenHeight) {
    return Container(
      constraints: BoxConstraints(minHeight: halfHeight),
      child: Stack(
        children: [
          Container(
            constraints: BoxConstraints(minHeight: screenHeight * 0.4),
            child: SizedBox(
              width: double.infinity,
              child: Image.asset(
                'assets/images/bubble_1.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            bottom: kPaddingXLarge,
            left: kPaddingLarge,
            right: kPaddingLarge,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildTitle(),
                const SizedBox(height: kPaddingXLarge),
                _buildProfileImage(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormAndButtons(double halfHeight) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: halfHeight),
      child: Column(
        children: [
          _buildForm(),
          Padding(
            padding: const EdgeInsets.only(
              top: kPaddingXLarge,
              left: kPaddingLarge,
              right: kPaddingLarge,
            ),
            child: _buildSignupButton(),
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: kPaddingMedium,
              left: kPaddingLarge,
              right: kPaddingLarge,
            ),
            child: _buildCancelButton(),
          ),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      'Create\nAccount',
      style: Theme.of(
        context,
      ).textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold),
    );
  }

  Widget _buildProfileImage() {
    return Material(
      shape: CircleBorder(),
      clipBehavior: Clip.hardEdge,
      child: InkWell(
        onTap: _onProfileImageTap,
        child: SizedBox(
          width: 120,
          height: 120,
          child: Image.asset(
            'assets/images/upload_photo.png',
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }

  Widget _buildForm() {
    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: kPaddingLarge),
        child: Column(
          spacing: kPaddingSmall,
          children: [
            _buildEmailField(),
            _buildPasswordField(),
            _buildPhoneNumberField(),
          ],
        ),
      ),
    );
  }

  Widget _buildEmailField() {
    return TextFormField(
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
    );
  }

  Widget _buildPasswordField() {
    return TextFormField(
      obscureText: _obscurePassword,
      obscuringCharacter: '●',
      keyboardType: TextInputType.visiblePassword,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Password is required';
        }

        return null;
      },
      decoration: InputDecoration(
        labelText: 'Password',
        suffixIcon: GestureDetector(
          onTap: () {
            setState(() => _obscurePassword = !_obscurePassword);
          },
          child: Icon(
            _obscurePassword ? Icons.visibility : Icons.visibility_off,
          ),
        ),
      ),
    );
  }

  Widget _buildPhoneNumberField() {
    return PhoneNumberField();
  }

  Widget _buildSignupButton() {
    return ElevatedButton(
      onPressed: _onSignupPressed,
      style: ElevatedButton.styleFrom(
        textStyle: Theme.of(
          context,
        ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w600),
      ),
      child: Text('Sign Up'),
    );
  }

  Widget _buildCancelButton() {
    return TextButton(onPressed: _onCancelPressed, child: Text('Cancel'));
  }

  void _onProfileImageTap() {
    print('onProfileImageTap');
  }

  void _onSignupPressed() {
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
