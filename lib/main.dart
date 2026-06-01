import 'dart:async';

import 'src/imports/core_imports.dart';
import 'src/imports/packages_imports.dart';
import 'src/app.dart';

Future<void> main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  // Reset any previously-persisted locale so that startLocale (Arabic) is
  // always applied on every launch. easy_localization saves locale under the
  // key 'locale' in SharedPreferences.
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove('locale');

  await EasyLocalization.ensureInitialized();
  await dotenv.load(fileName: '.env');

  unawaited(AppConfig.init());

  runApp(
    const LocalizationWrapper(
      child: StateWrapper(
        child: App(),
      ),
    ),
  );
}
