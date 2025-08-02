import 'package:flutter/material.dart';
import 'package:flutter_shoppe_ui_sample/theme/dimensions.dart';

enum MobileCountry {
  mm(code: "95", flag: "assets/images/flag_mm.png"),
  th(code: "65", flag: "assets/images/flag_th.png");

  final String code;
  final String flag;

  const MobileCountry({required this.code, required this.flag});
}

typedef MobileCountryChangedCallback = void Function(MobileCountry country);

class PhoneNumberField extends StatefulWidget {
  final MobileCountry? selectedMobileCountry;
  final MobileCountryChangedCallback? onMobileCountryChanged;

  const PhoneNumberField({
    super.key,
    this.selectedMobileCountry,
    this.onMobileCountryChanged,
  });

  @override
  State<PhoneNumberField> createState() => _PhoneNumberFieldState();
}

class _PhoneNumberFieldState extends State<PhoneNumberField> {
  MobileCountry _selectedMobileCountry = MobileCountry.mm;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Phone number is required';
        }

        return null;
      },
      decoration: InputDecoration(
        labelText: 'Phone Number',
        prefixIconConstraints: BoxConstraints(
          maxWidth: 78,
          minHeight: 56,
          maxHeight: 56,
        ),
        prefixIcon: PopupMenuButton(
          constraints: BoxConstraints.loose(Size.fromWidth(100)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(kWidgetBorderRadius),
          ),
          itemBuilder: (context) {
            return MobileCountry.values.map<PopupMenuItem>((mobileCountry) {
              return PopupMenuItem(
                onTap: () {
                  _changeMobileCountry(mobileCountry);
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Image.asset(
                      mobileCountry.flag,
                      fit: BoxFit.contain,
                      height: 24,
                    ),
                    Text("+ ${mobileCountry.code}"),
                  ],
                ),
              );
            }).toList();
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: kPaddingMedium),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 4,
              children: [
                SizedBox(
                  width: 30,
                  child: AspectRatio(
                    aspectRatio: 4 / 3,
                    child: Image.asset(
                      _selectedMobileCountry.flag,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                SizedBox(width: 12, child: Icon(Icons.keyboard_arrow_down)),
              ],
            ),
          ),
        ),
      ),

      keyboardType: TextInputType.phone,
    );
  }

  void _changeMobileCountry(MobileCountry mobileCountry) {
    setState(() {
      _selectedMobileCountry = mobileCountry;
    });

    widget.onMobileCountryChanged?.call(mobileCountry);
  }
}
