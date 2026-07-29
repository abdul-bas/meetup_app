import 'package:flutter/material.dart';
import 'package:meetup_app/controller/home_screen_controller.dart';
import 'package:meetup_app/core/theme/app_colors.dart';
import 'package:meetup_app/widgets/home/carousel_slider.dart';
import 'package:meetup_app/widgets/home/home_screen_label.dart';
import 'package:meetup_app/widgets/home/people_card.dart';
import 'package:meetup_app/widgets/home/smooth_indicator.dart';
import 'package:meetup_app/widgets/login/social_icon_button.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final ValueNotifier carouselIndex = ValueNotifier(0);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.arrow_back_ios, color: AppColors.navActive),
        ),
        title: Text(
          'Individual Meetup',
          style: TextStyle(
            color: AppColors.navActive,
            fontWeight: FontWeight.w600,
          ),
        ),
        shape: Border(bottom: BorderSide(width: 1.5, color: AppColors.border)),
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.all(15),
                height: 50,
                child: TextField(
                  decoration: InputDecoration(
                    prefixIcon: SocialIconButton(
                      assetPath: 'assets/search.png',
                      onPressed: () {},
                      size: 25,
                    ),
                    suffixIcon: SocialIconButton(
                      assetPath: 'assets/microphone.png',
                      onPressed: () {},
                      size: 25,
                    ),
                    hintText: 'Search',
                    hintStyle: const TextStyle(
                      color: Colors.grey,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 5),
              CarouselSliderHomeView(carouselIndex: carouselIndex,),
              SizedBox(height: 8),
              HomeSmoothIndicator(carouselIndex: carouselIndex),
              SizedBox(height: 30),
              HomeScreenLabel(text: 'Trending Popular People',),
              SizedBox(height: 8),
              PeopleCard(),
              SizedBox(height: 30),
              HomeScreenLabel(text: 'Top Trending Meetups',),
              SizedBox(height: 8),
              GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 18),
                shrinkWrap: true,
                itemCount: HomeScreenController.meetUps.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  mainAxisExtent: 225,
                ),
               itemBuilder: (context, index) => ClipRRect(
  borderRadius: BorderRadius.circular(12),
  child: Image.asset(
   HomeScreenController.meetUps[index]['image'],
    fit: BoxFit.cover,
  ),
),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
