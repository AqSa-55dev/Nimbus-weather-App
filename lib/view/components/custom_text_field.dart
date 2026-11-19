import 'package:flutter/material.dart';
import '../../utils/app_colors.dart';
class CustomTextField extends StatelessWidget {
  final String? hintText;
  final IconData? suffixIcon;
  final IconData? prefixIcon;
  final void Function()? onPrefixTap;
  final void Function()? onSuffixTap;
  final bool? isObscure;
  final TextEditingController? textFieldController;
  final bool showBorder;
  final bool isNumberInput;
  final FormFieldValidator<String>? validator;
  final Function(String)? onChanged;


  const CustomTextField( {super.key, this.hintText, this.suffixIcon, this.onSuffixTap, this.isObscure, this.showBorder=true, this.isNumberInput=false, this.textFieldController, this.prefixIcon, this.onPrefixTap, this.validator, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: onChanged,
      validator: validator,
      controller: textFieldController,
      keyboardType: isNumberInput?TextInputType.number:TextInputType.text,
      obscureText: isObscure??false,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.pureWhite,
        suffixIcon: InkWell(
            onTap: onSuffixTap,
            child: Icon(suffixIcon)),
        prefixIcon: InkWell(
            onTap: onPrefixTap,
            child: Icon(prefixIcon)),
        hintText: hintText,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: showBorder?AppColors.whiteColor:Colors.transparent,
            width: 2,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: showBorder?AppColors.whiteColor:Colors.transparent,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: showBorder? Colors.red :Colors.transparent,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: showBorder?Colors.red:Colors.transparent,
          ),
        ),
      ),

    );
  }
}
