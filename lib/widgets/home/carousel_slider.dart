
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:meetup_app/controller/home_screen_controller.dart';
import 'package:meetup_app/core/theme/app_colors.dart';

class CarouselSliderHomeView extends StatelessWidget {
  const CarouselSliderHomeView({super.key, required this.carouselIndex});
  final ValueNotifier carouselIndex;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 190,
      child: CarouselSlider.builder(
        itemBuilder: (context, index, realIndex) {
          final meetup = HomeScreenController.meetUps[index];
          return Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.red,
                  image: DecorationImage(image: AssetImage(meetup['image']),fit: BoxFit.cover
                  ,),
                ),
                margin: EdgeInsets.symmetric(horizontal: 15),
                width: double.infinity,

                alignment: Alignment.bottomLeft,
             
              ),
             Positioned.fill(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: LinearGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
              colors: [
                Colors.transparent,
                Colors.black.withValues(alpha:  0.2),
                Colors.black.withValues(alpha:  0.7),
              ],
            ),
          ),
        ),
      ),
    ),
              Positioned(bottom: 20, left: 35, child: Text(meetup['title'],style: TextStyle(
            color: AppColors.surface,
            fontWeight: FontWeight.w700,
            fontSize: 16
          ),)),
            ],
          );
        },
        itemCount: HomeScreenController.meetUps.length,
        options: CarouselOptions(
          height: 190,
          aspectRatio: 9 / 12,
          viewportFraction: 1,
          initialPage: 0,
          enableInfiniteScroll: true,
          reverse: false,
          autoPlay: true,
          autoPlayInterval: Duration(minutes: 15),

          autoPlayCurve: Curves.fastOutSlowIn,
          enlargeCenterPage: true,

          scrollDirection: Axis.horizontal,
          onPageChanged: (index, reason) {
            carouselIndex.value = index;
            carouselIndex.notifyListeners();
          },
        ),
      ),
    );
  }
}
