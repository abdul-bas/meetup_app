
import 'package:flutter/material.dart';
import 'package:meetup_app/provieder/login_provider.dart';

class AuthSubmitbutton extends StatelessWidget {
  const AuthSubmitbutton({
    super.key,
    required this.isButtonEnabled,
    required this._globalKey,
    required this.provider,
  });

  final bool isButtonEnabled;
  final GlobalKey<FormState> _globalKey;
  final LoginProvider provider;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isButtonEnabled
          ? () async {
              provider.onSubmit(_globalKey);
            }
          : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white24,
        side: isButtonEnabled
            ? BorderSide(
                color: Colors.blueAccent.withValues(alpha: 0.5),
                width: 2,
              )
            : null,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10),
        ),
      ),
      child: Text(
        'Submit',
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }
}
