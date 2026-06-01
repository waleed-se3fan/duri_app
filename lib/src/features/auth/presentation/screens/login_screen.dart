import 'package:duri/src/imports/core_imports.dart';
import 'package:duri/src/imports/packages_imports.dart';

import 'package:duri/src/features/auth/presentation/widgets/login_header.dart';
import 'package:duri/src/features/auth/presentation/widgets/login_form.dart';
import 'package:duri/src/features/auth/presentation/widgets/social_login_buttons.dart';
import 'package:duri/src/features/auth/presentation/widgets/signup_link.dart';

/// The main login screen that composes the authentication UI components.
class LoginScreen extends StatelessWidget {
  /// Creates a [LoginScreen] widget.
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return WebResponsiveLayout(
      bannerTitle: 'auth.log_in'.tr(),
      bannerSubtitle: 'auth.log_in_subtitle'.tr(),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const LoginHeader(),
          SizedBox(height: AppSpacing.xxxl.h),
          const LoginForm(),
          SizedBox(height: AppSpacing.xxxl.h),
          const SocialLoginButtons(),
          const SignUpLink(),
        ],
      ),
    );
  }
}
