import 'package:flutter/material.dart';

class UpdatedTextformfield extends StatelessWidget {
  final void Function(String?)? onSaved;
  const UpdatedTextformfield({super.key, required this.onSaved});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TextFormField(
        decoration: InputDecoration(
            filled: true,
            fillColor: Color(0xffE2E2E9),
            labelText: 'Enter your new Task'),
        validator: (value) {
          if (value == null || value.trim().isEmpty)
            return ' Please insert your new task ';
          return null;
        },
        onSaved: onSaved,
      ),
    );
  }
}
