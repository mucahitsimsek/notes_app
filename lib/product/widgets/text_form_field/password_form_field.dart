import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:notes_app/product/init/language/locale_keys.g.dart';
import 'package:notes_app/product/utils/extensions/context_extensions.dart';

class PasswordFormField extends StatefulWidget {
  const PasswordFormField({
    super.key,
    this.controller,
    this.labelText,
    this.validator,
  });
  final TextEditingController? controller;
  final String? labelText;
  final FormFieldValidator<String>? validator;

  @override
  State<PasswordFormField> createState() => _PasswordFormFieldState();
}

class _PasswordFormFieldState extends State<PasswordFormField> {
  bool _obscure = true;

  void _toggleObscure() {
    setState(() {
      _obscure = !_obscure;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      validator: widget.validator,
      obscureText: _obscure,
      decoration: InputDecoration(
        labelText: widget.labelText ?? LocaleKeys.login_passwordHintText.tr(),
        suffixIcon: IconButton(
          onPressed: _toggleObscure,
          icon: Icon(
            _obscure ? Icons.visibility_off : Icons.visibility,
            color: context.colorScheme.primary,
            size: 18.sp,
          ),
        ),
      ),
    );
  }
}
