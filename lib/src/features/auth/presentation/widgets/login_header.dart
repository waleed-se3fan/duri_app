import 'package:duri/src/imports/core_imports.dart';
import 'package:duri/src/imports/packages_imports.dart';

/// A widget that displays the login screen's title and subtitle.
class LoginHeader extends StatelessWidget {
  /// Creates a [LoginHeader] widget.
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = context.theme.colorScheme;
    final tt = context.theme.textTheme;

    return Column(
      children: [
        Text(
          'auth.log_in'.tr(),
          style: tt.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: AppSpacing.sm.h),
        Text(
          'auth.log_in_subtitle'.tr(),
          textAlign: TextAlign.center,
          style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
        ),
      ],
    );
  }
}
