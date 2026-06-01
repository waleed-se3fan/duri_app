import 'package:duri/src/imports/core_imports.dart';
import 'package:duri/src/imports/packages_imports.dart';

/// A widget that displays social sign-in buttons for Google, Facebook, and Apple.
class SocialLoginButtons extends StatelessWidget {
  /// Creates a [SocialLoginButtons] widget.
  const SocialLoginButtons({
    super.key,
    this.onGooglePressed,
    this.onFacebookPressed,
    this.onApplePressed,
  });

  /// Callback when the Google sign-in button is pressed.
  final VoidCallback? onGooglePressed;

  /// Callback when the Facebook sign-in button is pressed.
  final VoidCallback? onFacebookPressed;

  /// Callback when the Apple sign-in button is pressed.
  final VoidCallback? onApplePressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 20.w,
          children: [
            SizedBox(
              width: 50.w,
              height: 50.w,
              child: TextButton(
                onPressed: onGooglePressed ?? () {},
                style: TextButton.styleFrom(
                  backgroundColor:
                      const Color(0xFFEA4335).withValues(alpha: 0.8),
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  shape: const RoundedRectangleBorder(
                    borderRadius: AppBorders.button,
                  ),
                ),
                child: SvgPicture.asset(AppAssets.googleIcon),
              ),
            ),
            SizedBox(
              width: 50.w,
              height: 50.w,
              child: TextButton(
                onPressed: onFacebookPressed ?? () {},
                style: TextButton.styleFrom(
                  backgroundColor: const Color(0xFF4285F4),
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  shape: const RoundedRectangleBorder(
                    borderRadius: AppBorders.button,
                  ),
                ),
                child: SvgPicture.asset(AppAssets.facebookIcon),
              ),
            ),
            SizedBox(
              width: 50.w,
              height: 50.w,
              child: TextButton(
                onPressed: onApplePressed ?? () {},
                style: TextButton.styleFrom(
                  backgroundColor: const Color(0xFF000000),
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  shape: const RoundedRectangleBorder(
                    borderRadius: AppBorders.button,
                  ),
                ),
                child: SvgPicture.asset(AppAssets.appleIcon),
              ),
            ),
          ],
        ),
        SizedBox(height: AppSpacing.xl.h),
      ],
    );
  }
}
