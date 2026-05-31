import '../../imports/imports.dart';

/// A wrapper to initialize [ScreenUtil] with design-specific constraints.
class ScreenUtilWrapper extends StatelessWidget {
  final Widget child;
  final Size designSize;
  final bool minTextAdapt;
  final bool splitScreenMode;

  const ScreenUtilWrapper({
    super.key,
    required this.child,
    this.designSize = const Size(360, 690),
    this.minTextAdapt = true,
    this.splitScreenMode = true,
  });

  @override
  Widget build(BuildContext context) {
    Size currentSize;
    try {
      final view = View.of(context);
      currentSize = view.physicalSize / view.devicePixelRatio;
    } catch (_) {
      currentSize = designSize;
    }

    final shouldDisableScaling = currentSize.width > 450;
    final dynamicDesignSize = shouldDisableScaling ? currentSize : designSize;

    return ScreenUtilInit(
      designSize: dynamicDesignSize,
      minTextAdapt: minTextAdapt,
      splitScreenMode: splitScreenMode,
      builder: (context, _) => child,
    );
  }
}
