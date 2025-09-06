import 'package:flutter/material.dart';

class NameTextformfieldWidget extends StatefulWidget {
  final void Function(String?)? onSaved;
  final TextEditingController nameInput;
  const NameTextformfieldWidget(
      {super.key, required this.onSaved, required this.nameInput});

  @override
  State<NameTextformfieldWidget> createState() =>
      _NameTextformfieldWidgetState();
}

class _NameTextformfieldWidgetState extends State<NameTextformfieldWidget> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.nameInput,
      decoration: InputDecoration(
        labelText: 'Please Enter Your Name',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(10),
          ),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          setState(() {
            widget.nameInput.clear();
          });
          return 'Invalid Name Input';
        }
        return null;
      },
      onSaved: widget.onSaved,
    );
  }
}
