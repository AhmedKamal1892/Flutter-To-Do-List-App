import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:to_do_list/pages/login_screen/login_widgets/name_textformfield_widget.dart';
import 'package:to_do_list/pages/login_screen/login_widgets/password_textformfield_widget.dart';
import 'package:to_do_list/pages/login_screen/login_widgets/welcome_and_image_widget.dart';
import 'package:to_do_list/pages/tasks_screen/tasks_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  String? nameValue;
  String? passwordValue;
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  @override
  void initState() {
    super.initState();
    _loadLogin();
  }

  //value of name and password are existed inside local databse so on rebuild , it will shown with latest value
  Future<void> _loadLogin() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _nameController.text = prefs.getString('name') ?? '';
      _passwordController.text = prefs.getString('password') ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                children: [
                  WelcomeAndImageWidget(),
                  Form(
                    key: formKey,
                    child: Column(
                      children: [
                        NameTextformfieldWidget(
                            nameInput: _nameController,
                            onSaved: (newValue) => nameValue = newValue),
                        const SizedBox(height: 16),
                        PasswordTextformfieldWidget(
                            passwordInput: _passwordController,
                            onSaved: (newValue) => passwordValue = newValue),
                        const SizedBox(height: 16),
                        ElevatedButton(
                            onPressed: dataValidation,
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Text(
                                'Submit',
                                style: TextStyle(fontSize: 20),
                              ),
                            ))
                      ],
                    ),
                  )
                ],
              )),
        ),
      ),
    );
  }

  Future<void> dataValidation() async {
    final isDataValid = formKey.currentState?.validate() ?? false;
    if (isDataValid) {
      formKey.currentState?.save();
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setString('name', nameValue!);
      prefs.setString('password', passwordValue!);
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => TaskScreen(name: nameValue!)));
    }
  }
}
