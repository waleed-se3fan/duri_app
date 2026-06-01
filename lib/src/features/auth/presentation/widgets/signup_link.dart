import 'package:duri/src/imports/core_imports.dart';
import 'package:duri/src/imports/packages_imports.dart';

/// A widget that displays the "Don't have an account? Sign up" redirect link.
class SignUpLink extends StatelessWidget {
  /// Creates a [SignUpLink] widget.
  const SignUpLink({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = context.theme.colorScheme;
    final tt = context.theme.textTheme;

    return InkWell(
      onTap: () {
        context.push(AppRoutes.signup);
      },
      child: RichText(
        text: TextSpan(
          text: 'auth.dont_have_account'.tr(),
          style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
          children: [
            TextSpan(
              text: 'auth.sign_up'.tr(),
              style: TextStyle(
                color: cs.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
