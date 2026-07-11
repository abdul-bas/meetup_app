
import 'package:flutter/material.dart';

class AuthDivider extends StatelessWidget {
  const AuthDivider({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 15,
      children: [
        Expanded(child: Divider(color: Colors.grey.shade300)),
        Text('or'),
        Expanded(child: Divider(color: Colors.grey.shade300)),
      ],
    );
  }
}
