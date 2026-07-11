
import 'package:flutter/material.dart';
import 'package:meetup_app/controller/home_screen_controller.dart';
import 'package:meetup_app/core/theme/app_colors.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomeSmoothIndicator extends StatelessWidget {
  const HomeSmoothIndicator({
    super.key,
    required this.carouselIndex,
  });

  final ValueNotifier<dynamic> carouselIndex;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: carouselIndex,
      builder: (context, value, child) {
        return AnimatedSmoothIndicator(
          activeIndex: value,
          count: HomeScreenController.meetUps.length,
          effect: SlideEffect(
            spacing: 8.0,
            radius: 4.0,
            dotWidth: 8.0,
            dotHeight: 8.0,
            paintStyle: PaintingStyle.stroke,
            strokeWidth: 1.5,
            dotColor:AppColors.navInactive,
            activeDotColor:AppColors.navActive,
          ),
        );
      }
    );
  }
}
