import 'package:ecommerceapp/core/utils/app_text_styles.dart';
import 'package:ecommerceapp/core/utils/colors_manager.dart';
import 'package:flutter/material.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    required this.hintText,
    this.iconShow = false,
    required this.keyboardType,
    this.onSaved,
    this.validator,
      this.isEmailValidator= false
  });

  final String? hintText;
  final bool iconShow;
  final TextInputType keyboardType;
  final void Function(String?)? onSaved;
   final String? Function(String?)? validator ;
   final bool isEmailValidator  ;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool iconVisible = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: widget.iconShow ? iconVisible : false,
      onSaved: widget.onSaved,
      validator:  widget.isEmailValidator ? (value) => widget.validator!(value) : (value) {
        if (value == null || value.isEmpty) {
          return 'هذا الحقل مطلوب';
        }
        return null;
      },
      keyboardType: widget.keyboardType,
      decoration: InputDecoration(
        fillColor: ColorsManager.textFieldBackColor,
        filled: true,
        contentPadding: const EdgeInsets.all(16.0),
        hintText: widget.hintText,
        hintStyle:
            TextStyles.bold13.copyWith(color: ColorsManager.hintTextColor),
        suffixIcon: widget.iconShow
            ? GestureDetector(
                onTap: () {
                  setState(() {
                    iconVisible = !iconVisible;
                  });
                },
                child: Icon(
                  iconVisible ? Icons.visibility : Icons.visibility_off,
                  color: const Color(0xFFC9CECF),
                ),
              )
            : null,
        border: buildBorder(),
        enabledBorder: buildBorder(),
        focusedBorder: buildBorder(),
      ),
    );
  }

  OutlineInputBorder buildBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(4),
      borderSide: BorderSide(color: ColorsManager.textFieldBorderColor),
    );
  }
}
