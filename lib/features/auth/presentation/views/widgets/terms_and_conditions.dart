import 'package:ecommerceapp/core/utils/app_text_styles.dart';
import 'package:ecommerceapp/core/utils/colors_manager.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class TermsAndConditions extends StatefulWidget {
  TermsAndConditions({super.key, required this.onChanged});
  final ValueChanged<bool> onChanged;
  @override
  State<TermsAndConditions> createState() => _TermsAndConditionsState();
}

class _TermsAndConditionsState extends State<TermsAndConditions> {
  bool? isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
    
        GestureDetector(
          onTap: () {
            setState(() {
              isChecked = !isChecked!;
              widget.onChanged(isChecked!);
            });
          },
          child: Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: isChecked! ? ColorsManager.primaryColor : Colors.white,
              border: Border.all(width: 1.5, color: const Color(0xFFDCDEDE)),
              borderRadius: BorderRadius.circular(6),
            ),
            child:
                isChecked!
                    ? Center(
                      child: Icon(Icons.check, color: Colors.white, size: 20),
                    )
                    : null,
          ),
        ),
          const SizedBox(width: 16),

        Expanded(
          child: RichText(
            text: TextSpan(
              style: TextStyles.semiBold13.copyWith(
                color: const Color(0xFF949D9E),
                fontFamily: "Cairo",
              ),
              children: [
                const TextSpan(text: "By creating an account, "),
                TextSpan(
                  text: "you agree to our Terms and Conditions.",
                  style: TextStyles.semiBold13.copyWith(
                    color: const Color(0xFF2D9F5D),
                  ),
                  recognizer:
                      TapGestureRecognizer()
                        ..onTap = () {
                          // Navigate to terms page
                        },
                ),
              ],
            ),
          ),
        ),
       
      ],
    );
  }
}
