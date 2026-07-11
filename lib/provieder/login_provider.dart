// ignore_for_file: empty_catches

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:meetup_app/core/utils/healpers/healpers.dart';

class LoginProvider extends ChangeNotifier {
  LoginProvider() {
    emailOrmobController.addListener(_checkFields);
    passwordController.addListener(_checkFields);
  }

  final emailOrmobController = TextEditingController();
  final passwordController = TextEditingController();

  bool isButtonEnabled = false;

  void _checkFields() {
    isButtonEnabled =
        emailOrmobController.text.trim().isNotEmpty &&
        passwordController.text.trim().isNotEmpty;

    notifyListeners();
  }

  void onSubmit(GlobalKey<FormState> formKey) async {
    if (!isButtonEnabled) return;

    if (formKey.currentState!.validate()) {
      try {
        final url = Uri.parse('https://apiv2stg.promilo.com/user/oauth/token');
        final response = await http.post(
          url,
          headers: {'Authorization': 'Basic UHJvbWlsbzpxNCE1NkBaeSN4MiRHQg=='},
          body: {
            "username": emailOrmobController.text.trim(),
            "password": hashPassword(passwordController.text.trim()),
            "grant_type": "password",
          },
        );
        if (response.statusCode == 200 || response.statusCode == 2001) {
          print('.................success..........');
        }else{
            print('.................faild..........');
        }
      } catch (e) {
          print('\n.................$e..........\n');
      }
    }
  }

  @override
  void dispose() {
    emailOrmobController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
