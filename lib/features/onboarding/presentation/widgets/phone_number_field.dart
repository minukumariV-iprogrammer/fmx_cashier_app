import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../domain/entities/country.dart'; // Import ScreenUtil

final List<Country> _defaultCountries = [
  Country(name: 'India', isoCode: 'IN', dialCode: '+91', flagEmoji: '🇮🇳'),
];

class CustomPhoneNumberField extends StatefulWidget {
  final TextEditingController phoneNumberController;
  final String? initialCountryIsoCode;
  final void Function(String countryDialCode, String countryIsoCode) onCountryChanged;
  final void Function(String localNumber) onLocalPhoneNumberChanged;
  final String? Function(String?)? validator;
  final TextStyle? style;
  final InputDecoration? decoration;
  final FocusNode focusNode;

  const CustomPhoneNumberField({
    required this.phoneNumberController,
    required this.onCountryChanged,
    required this.onLocalPhoneNumberChanged,
    required this.focusNode,
    super.key,
    this.initialCountryIsoCode = 'IN',
    this.validator,
    this.style,
    this.decoration
  });

  @override
  State<CustomPhoneNumberField> createState() => _CustomPhoneNumberFieldState();
}

class _CustomPhoneNumberFieldState extends State<CustomPhoneNumberField> {
  Country? _selectedCountry;
  final List<Country> _countries = _defaultCountries;

  @override
  void initState() {
    super.initState();

    if (_countries.isNotEmpty) {
      _selectedCountry = _countries.firstWhere(
            (country) => country.isoCode == (widget.initialCountryIsoCode ?? 'IN'),
        orElse: () => _countries.first,
      );
    }

    if (_selectedCountry != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          widget.onCountryChanged(_selectedCountry!.dialCode, _selectedCountry!.isoCode);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final effectiveDecoration = widget.decoration ?? const InputDecoration();
    // Default TextStyle now uses .sp for font size
    final effectiveTextStyle = widget.style ?? Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 18.sp, letterSpacing: 1.5);


    final Widget prefixWidget = Padding(
      // Adjusted padding with .w for horizontal scaling
      padding: EdgeInsets.only(left: 12.w, right: 8.w),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _selectedCountry?.flagEmoji ?? '🇮🇳',
            style: effectiveTextStyle?.copyWith(
              // Base font size will be in .sp, fallback also in .sp
              fontSize: (effectiveTextStyle.fontSize ?? 18.sp),
            ),
          ),
          SizedBox(width: 8.w), // Scaled width
          Text(
            _selectedCountry?.dialCode ?? '+91',
            style: effectiveTextStyle, // Inherits responsive font size
          ),
          Container(
            // Height scales with font size (which is responsive)
            height: (effectiveTextStyle?.fontSize ?? 18.sp),
            width: 1.w, // Scaled width for the divider line
            color: Colors.grey.shade400,
            // Margin uses .w for horizontal scaling
            margin: EdgeInsets.only(left: 8.w, right: 4.w),
          ),
        ],
      ),
    );

    return TextFormField(
      controller: widget.phoneNumberController,
      keyboardType: TextInputType.phone,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      decoration: effectiveDecoration.copyWith(
        labelText: effectiveDecoration.labelText ?? 'Mobile Number',
        hintText: effectiveDecoration.hintText ?? 'Enter Mobile Number',
        prefixIcon: prefixWidget,
        counterText: "",
        prefixIconConstraints: const BoxConstraints(), // Default usually fine
      ),
      style: effectiveTextStyle,
      focusNode: widget.focusNode,
      maxLength: 10,
      showCursor: true,
      enableInteractiveSelection: true,
      onChanged: widget.onLocalPhoneNumberChanged,
      validator: widget.validator,
    );
  }
}