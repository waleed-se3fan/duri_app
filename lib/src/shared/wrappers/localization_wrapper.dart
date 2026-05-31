import 'package:duri/src/imports/imports.dart';

class LocalizationWrapper extends StatelessWidget {
  const LocalizationWrapper({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return EasyLocalization(
      supportedLocales: const [
        Locale('ar'),
        Locale('en'),
      ],
      startLocale: const Locale('ar'),
      fallbackLocale: const Locale('ar'),
      saveLocale: true,
      path: 'assets/translations',
      child: child,
    );
  }
}
