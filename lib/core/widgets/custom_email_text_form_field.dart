
import 'package:ecommerceapp/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';

CustomTextFormField customEmailTextFormField({
  required void Function(String?) onSaved,
}) {
  return CustomTextFormField(
    onSaved: onSaved,
    isEmailValidator: true,
    validator: (value) {
      if (value == null || value.isEmpty) {
        return "هذا الحقل مطلوب";
      }
      if (!value.contains("@gmail.com") && !value.contains("@yahoo.com")) {
        return "يجب ان ينتهي البريد الالكتروني ب @gmail.com او @yahoo.com";
      }
      return null;
    },
    hintText: "Email Address",
    keyboardType: TextInputType.emailAddress,
  );
}