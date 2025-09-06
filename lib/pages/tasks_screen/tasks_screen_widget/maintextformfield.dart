import 'package:flutter/material.dart';

class MainTextFormField extends StatelessWidget {
  final void Function(String?)? onSaved;
  final TextEditingController textEditor;
  final FocusNode focusNode;

  const MainTextFormField(
      {super.key,
      required this.textEditor,
      required this.onSaved,
      required this.focusNode});

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: TextFormField(
      focusNode: focusNode,
      controller: textEditor,
      decoration: InputDecoration(
        filled: true,
        fillColor: Color(0xffE2E2E9),
        labelText: 'Enter Your Task',
        border: UnderlineInputBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(4.0), topRight: Radius.circular(4.0)),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty)
          return 'Please Insert a Task ';
        return null;
      },
      onSaved: onSaved,
    ));
  }
}
