import 'package:flutter/material.dart';
import 'package:meetup_app/provieder/login_provider.dart';
import 'package:meetup_app/screens/home_screen/home_screen.dart';
import 'package:meetup_app/screens/login_screen/login_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MeetUpApp());
}

class MeetUpApp extends StatelessWidget {
  const MeetUpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (context) => LoginProvider(),)],
      child: MaterialApp(debugShowCheckedModeBanner: false,
      initialRoute: 'home',
      routes: {
        'home':(context) => HomeScreen(),
        'login' :(context)=>LoginScreen(),
      },),
    );
  }
}
