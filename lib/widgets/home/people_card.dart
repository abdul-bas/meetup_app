import 'package:flutter/material.dart';
import 'package:meetup_app/controller/home_screen_controller.dart';
import 'package:meetup_app/core/theme/app_colors.dart';

class PeopleCard extends StatelessWidget {
  const PeopleCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: PageView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: HomeScreenController.authorStats.length,
        itemBuilder: (context, index) {
          final people = HomeScreenController.authorStats[index];
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 15),
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(width: 1,color: Colors.grey.shade400),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      height: 50,
                      width: 50,
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(width: 1),
                      ),
                      child: Image.asset(people['icon'], fit: BoxFit.fill),
                    ),
                    SizedBox(width: 10),
                    Column(crossAxisAlignment: CrossAxisAlignment.start,
                      children: [Text( people['title'],style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppColors.navActive,
                              fontSize: 16,
                            ),),Text(people['count'],style: TextStyle(
                              color: AppColors.navInactive,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ),)],)
                  
                  ],
                ),
                Divider(),
                Row(
                  children: List.generate(
                    HomeScreenController.peopleImages.length,
                    (index) => Transform.translate(
                      offset: Offset(
                        -15.0 * index,
                        0,
                      ),
                      child:  Container(
                        width: 60,height: 60,
                        decoration: BoxDecoration(color: Colors.red,
                          shape: BoxShape.circle,  image: DecorationImage(image: AssetImage(HomeScreenController.peopleImages[index]),fit: BoxFit.cover),
                        boxShadow:[
                          BoxShadow(
        color: Colors.black.withValues(alpha:  0.2),
        offset: const Offset(0, 4), // dx, dy
        blurRadius: 8,
        spreadRadius: 2,
      ),
                        ] ,
                          ),
                        
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 8),
                Align(
                  alignment: AlignmentGeometry.bottomEnd,
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 8, horizontal: 25),
                    decoration: BoxDecoration(
                    
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.blueAccent,
                    ),
                    child: Text(
                      'See more',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
