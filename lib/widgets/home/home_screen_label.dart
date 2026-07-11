import 'package:flutter/material.dart';
import 'package:meetup_app/core/theme/app_colors.dart';

class HomeScreenLabel extends StatelessWidget {
  const HomeScreenLabel({super.key,required this.text});
final  String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Align(
        alignment: AlignmentGeometry.centerStart,
        child: Text(text,style: TextStyle(fontWeight: FontWeight.w600,color: AppColors.navActive,fontSize: 16),),
      ),
    );
  }
}
