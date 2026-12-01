import 'package:contact_app/utils/app_colors.dart';
import 'package:flutter/material.dart';


typedef Validate = String? Function(String?);
typedef OnChanged = void Function(String);

class TextFormFieldWidget extends StatelessWidget {
  final String hintText;
  final TextInputType textInputType;
  final TextEditingController controller;
  final Validate validate;
  final OnChanged _onChanged;

  const TextFormFieldWidget({
    super.key,
    required this.hintText,
    required this.controller,
    required this.validate,
    required this._onChanged,
    this.textInputType = TextInputType.name,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: textInputType,
      style: TextStyle(color: AppColors.lightBlueColor, fontSize: 16),
      cursorColor: AppColors.goldColor,
      cursorErrorColor: AppColors.redColor,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: AppColors.lightBlueColor, fontSize: 16),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: AppColors.goldColor, width: 1),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: AppColors.goldColor, width: 2),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: AppColors.redColor, width: 1),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: AppColors.redColor, width: 2),
        ),
      ),

      validator: validate,
      onChanged: _onChanged,
    );
  }
}
