import 'package:flutter/material.dart';

class PasswordTextformfieldWidget extends StatefulWidget {
  final void Function(String?)? onSaved;
  final TextEditingController passwordInput;
  const PasswordTextformfieldWidget(
      {super.key, required this.onSaved, required this.passwordInput});

  @override
  State<PasswordTextformfieldWidget> createState() =>
      _PasswordTextformfieldWidgetState();
}

class _PasswordTextformfieldWidgetState
    extends State<PasswordTextformfieldWidget> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.passwordInput,
      decoration: InputDecoration(
        labelText: 'Please Enter Your Password',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(10),
          ),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          setState(() {
            widget.passwordInput.clear();
          });
          return 'Please Enter a Password';
        }
        String pattern =
            r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$';
        RegExp regexPassword = RegExp(pattern);
        if (regexPassword.hasMatch(value)) {
          return null;
        }
        widget.passwordInput.clear();
        return 'Enter a Valid Password';
      },
      onSaved: widget.onSaved,
    );
  }
}
