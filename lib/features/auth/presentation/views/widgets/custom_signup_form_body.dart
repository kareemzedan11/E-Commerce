import 'package:ecommerceapp/core/utils/app_text_styles.dart';
import 'package:ecommerceapp/core/utils/colors_manager.dart';
import 'package:ecommerceapp/core/widgets/custom_email_text_form_field.dart';
import 'package:ecommerceapp/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';

class CustomSignupFormBody extends StatelessWidget {
  const CustomSignupFormBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: buildLabeledTextField(
                label: "First Name",
                hintText: "First Name",
                keyboardType: TextInputType.name,
                isEmail: false,

              ),
            ),
            const SizedBox(width: 16), // مسافة بين الحقلين
            Expanded(
              child: buildLabeledTextField(
                label: "Last Name",
                hintText: "Last Name",
                keyboardType: TextInputType.name,
                isEmail: false,
              ),
            ),
          ],
        ),
        SizedBox(height: 16),
              buildLabeledTextField(
                label: "Email",
                hintText: "Email Address",
                keyboardType: TextInputType.emailAddress,
                isEmail: true,
                isEmailValidator: true
              ),
        SizedBox(height: 16),

    buildLabeledTextField(
                label: "Password",
                hintText: "Password",
                keyboardType: TextInputType.visiblePassword,
                isEmail: false,
                iconShow: true,
                


              ),
      ],
    );
  }
}


Widget buildLabeledTextField({
  required String label,
  required String hintText,
  required TextInputType keyboardType,
  required bool isEmail,
  bool isEmailValidator = false,
  bool iconShow = false,
  FormFieldSetter<String>? onSaved,
  FormFieldValidator<String>? validator,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: TextStyles.semiBold16.copyWith(color: Colors.black),
      ),
      const SizedBox(height: 8),
      isEmail
          ? customEmailTextFormField(
              onSaved: (p0) {
                
              },

       
            )
          : CustomTextFormField(
              hintText: hintText,
              keyboardType: keyboardType,
              isEmailValidator: isEmailValidator,
              iconShow: iconShow,
              onSaved: onSaved,
              validator: validator,
            ),
    ],
  );
}
