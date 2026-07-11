import 'package:flutter/material.dart';

class SocialIconButton extends StatelessWidget {
  final String assetPath;
  final VoidCallback onPressed;
  final double? size;

  const SocialIconButton({
    super.key,
    required this.assetPath,
    required this.onPressed,
    this.size
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: Image.asset(assetPath, height:size?? 32, width:size?? 32),
    );
  }
}
