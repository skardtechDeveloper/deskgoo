import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../routes/app_route_names.dart';
import '../../../themes/custom_colors.dart';
import '../../../widgets/text/custom_text.dart';
import '../../../widgets/text_form_field/custom_text_form_field.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 26.0, horizontal: 12.0),
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: AlignmentGeometry.center,
                child: Text(
                  'Telemko',
                  style: TextStyle(
                    color: CustomColors.primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                  ),
                ),
              ),
              const SizedBox(height: 36),
              Text(
                'Welcome Back',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
              ),
              const SizedBox(height: 16),
              CustomText(text: 'Phone/Email', isContent: true),
              const SizedBox(height: 8),
              CustomTextFromField(
                controller: controller,
                hintText: 'Phone number or email',
                validator: (value) {
                  return null;
                },
              ),
              const SizedBox(height: 12),
              CustomText(text: 'Password', isContent: true),
              const SizedBox(height: 8),
              CustomTextFromField(
                controller: controller,
                hintText: 'Password',
                obscure: true,
                applySuffixIcon: true,
                suffixIcon: Icon(Icons.visibility_off),
                validator: (value) {
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Align(
                alignment: AlignmentGeometry.centerRight,
                child: Text(
                  'Forgot Password ?',
                  style: TextStyle(
                    color: CustomColors.primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: MediaQuery.of(context).size.width,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    GoRouter.of(
                      context,
                    ).pushNamed(AppRouteName.adminDashboardRouteName);
                  },
                  child: CustomText(text: 'Login', isSubHeading: true),
                ),
              ),
              Spacer(),
              Align(
                alignment: AlignmentGeometry.bottomCenter,
                child: Text.rich(
                  TextSpan(
                    text: 'Don\'t have an account? ', // Default style for "Hello "
                    children: <TextSpan>[
                      TextSpan(
                        text: 'Sign Up',
                        style: TextStyle(fontWeight: FontWeight.bold, color: CustomColors.primaryColor), // Italic and blue for " world!"
                      ),
                    ],
                  ),
                )
              ),
            ],
          ),
        ),
      ),
    );
  }
}
