import 'package:flutter/material.dart';
import 'package:meetup_app/controller/login_controller.dart';
import 'package:meetup_app/core/theme/app_colors.dart';
import 'package:meetup_app/provieder/login_provider.dart';
import 'package:meetup_app/widgets/login/auth_button.dart';
import 'package:meetup_app/widgets/login/auth_divider.dart';
import 'package:meetup_app/widgets/login/auth_text_form_field.dart';
import 'package:meetup_app/widgets/login/social_icon_button.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'promilo',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Form(
              key: _globalKey,
              child: Column(
                children: [
                  SizedBox(height: 40),
                  Text(
                    'Hi, Welcome Back!',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.navActive,
                    ),
                  ),
                  SizedBox(height: 40),
                  Align(
                    alignment: AlignmentGeometry.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'Please Sign in to continue',
                        style: TextStyle(
                          color: const Color.fromARGB(255, 42, 73, 146),
                        ),
                      ),
                    ),
                  ),

                  AuthTextFormField(
                    controller: context
                        .read<LoginProvider>()
                        .emailOrmobController,
                    hint: 'Enter Email or Mob No.',
                    validator: LoginController.emailOrMobile,
                  ),
                  SizedBox(height: 8),
                  Align(
                    alignment: AlignmentGeometry.centerRight,
                    child: InkWell(
                      child: Text(
                        'Sign In With OTP',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.blueAccent,
                        ),
                      ),
                    ),
                  ),

                  Align(
                    alignment: AlignmentGeometry.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'Password',
                        style: TextStyle(
                          color: const Color.fromARGB(255, 42, 73, 146),
                        ),
                      ),
                    ),
                  ),

                  AuthTextFormField(
                    controller: context
                        .read<LoginProvider>()
                        .passwordController,
                    hint: 'Enter Password',
                    validator: LoginController.password,
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        width: 15,
                        height: 15,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(3),
                          border: Border.all(width: 1, color: Colors.grey),
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Remember Me',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                      Expanded(
                        child: Align(
                          alignment: AlignmentGeometry.centerEnd,
                          child: InkWell(
                            child: Text(
                              'Forget Password',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Colors.blueAccent,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: Consumer<LoginProvider>(
                      builder: (context, provider, child) {
                        final isButtonEnabled = provider.isButtonEnabled;
                        return AuthSubmitbutton(
                          provider: provider,
                          isButtonEnabled: isButtonEnabled,
                          globalKey: _globalKey,
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 40),
                  AuthDivider(),
                  SizedBox(height: 40),
                  Row(
                    spacing: 8,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SocialIconButton(
                        assetPath: 'assets/image.png',
                        onPressed: () {},
                      ),
                      SocialIconButton(
                        assetPath:
                            'assets/in_linked_linkedin_media_social_icon_124259.ico',
                        onPressed: () {},
                      ),
                      SocialIconButton(
                        assetPath:
                            'assets/social_media_icons_flat_shadow_set_512x512_0000_facebook_icon-icons.com_76449.ico',
                        onPressed: () {},
                      ),
                      SocialIconButton(
                        assetPath:
                            'assets/iconfinder-social-media-applications-3instagram-4102579_113804.ico',
                        onPressed: () {},
                      ),
                      SocialIconButton(
                        assetPath:
                            'assets/iconfinder-social-media-applications-23whatsapp-4102606_113811.ico',
                        onPressed: () {},
                      ),
                    ],
                  ),
                  SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Business User?'),
                      Text("Don't have an account"),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        child: Text(
                          'Login Here',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.blueAccent,
                          ),
                        ),
                      ),
                      InkWell(
                        child: Text(
                          "Sign Up",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.blueAccent,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 40),
                  Align(
                    alignment: AlignmentGeometry.bottomCenter,
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.black,
                        ),
                        children: [
                          TextSpan(
                            text: 'By continuing, you agree to\n Promilo\'s. ',
                            style: TextStyle(color: Colors.grey),
                          ),
                          TextSpan(
                            text: ' Terms of Use & Privacy Policy',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
