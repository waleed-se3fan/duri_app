import '../../imports/imports.dart';

class WebResponsiveLayout extends StatelessWidget {
  const WebResponsiveLayout({
    super.key,
    required this.child,
    this.bannerTitle,
    this.bannerSubtitle,
    this.showLanguageSelector = true,
  });

  final Widget child;
  final String? bannerTitle;
  final String? bannerSubtitle;
  final bool showLanguageSelector;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final screenWidth = context.width;
    final isDesktop = screenWidth >= 900;

    // Language Toggle widget
    Widget buildLanguageToggle() {
      final currentLocale = context.locale;
      final isAr = currentLocale.languageCode == 'ar';

      return Container(
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: colorScheme.outlineVariant.withValues(alpha: 0.3),
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _LocaleButton(
              label: 'EN',
              isSelected: !isAr,
              onTap: () {
                if (isAr) {
                  context.setLocale(const Locale('en'));
                }
              },
            ),
            _LocaleButton(
              label: 'AR',
              isSelected: isAr,
              onTap: () {
                if (!isAr) {
                  context.setLocale(const Locale('ar'));
                }
              },
            ),
          ],
        ),
      );
    }

    if (!isDesktop) {
      // Mobile & Tablet Layout
      return Scaffold(
        backgroundColor: colorScheme.surface,
        body: SafeArea(
          child: Stack(
            children: [
              Center(
                child: SingleChildScrollView(
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 480),
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg.w,
                      vertical: AppSpacing.xl.h,
                    ),
                    child: child,
                  ),
                ),
              ),
              if (showLanguageSelector)
                Positioned(
                  top: AppSpacing.md.h,
                  right: context.locale.languageCode == 'ar' ? null : AppSpacing.md.w,
                  left: context.locale.languageCode == 'ar' ? AppSpacing.md.w : null,
                  child: buildLanguageToggle(),
                ),
            ],
          ),
        ),
      );
    }

    // Desktop Split-Screen Layout
    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: Row(
        textDirection: Directionality.of(context),
        children: [
          // Visual Banner Panel (Left/Right depending on LTR/RTL)
          Expanded(
            flex: 11,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    colorScheme.primary,
                    colorScheme.primaryContainer,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Stack(
                children: [
                  // Decorative background shapes
                  Positioned(
                    top: -100.h,
                    left: -100.w,
                    child: CircleAvatar(
                      radius: 200.r,
                      backgroundColor: Colors.white.withValues(alpha: 0.05),
                    ),
                  ),
                  Positioned(
                    bottom: -150.h,
                    right: -50.w,
                    child: CircleAvatar(
                      radius: 300.r,
                      backgroundColor: colorScheme.tertiary.withValues(alpha: 0.1),
                    ),
                  ),
                  // Banner content centered
                  Padding(
                    padding: EdgeInsets.all(AppSpacing.xxl.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSpacing.md.w,
                            vertical: AppSpacing.xs.h,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(20.r),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.2),
                            ),
                          ),
                          child: Text(
                            'duri web'.toUpperCase(),
                            style: textTheme.labelMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ),
                        SizedBox(height: AppSpacing.lg.h),
                        Text(
                          bannerTitle ?? 'onboarding.onboarding_title_1'.tr(),
                          style: textTheme.displayMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            height: 1.1,
                          ),
                        ).animate().fade(duration: 500.ms).slideX(begin: -0.2),
                        SizedBox(height: AppSpacing.md.h),
                        Text(
                          bannerSubtitle ?? 'onboarding.onboarding_subtitle_1'.tr(),
                          style: textTheme.titleMedium?.copyWith(
                            color: Colors.white.withValues(alpha: 0.8),
                            fontWeight: FontWeight.normal,
                          ),
                        ).animate().fade(delay: 200.ms, duration: 500.ms).slideX(begin: -0.1),
                        SizedBox(height: AppSpacing.xxl.h),
                        // Glassmorphism Card
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20.r),
                          child: BackdropFilter(
                            filter: ColorFilter.mode(
                              Colors.white.withValues(alpha: 0.07),
                              BlendMode.srcOver,
                            ),
                            child: Container(
                              width: 380.w,
                              padding: EdgeInsets.all(AppSpacing.lg.w),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.05),
                                borderRadius: BorderRadius.circular(20.r),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.15),
                                ),
                              ),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 24.r,
                                    backgroundColor: colorScheme.onPrimary.withValues(alpha: 0.2),
                                    child: const Icon(
                                      Icons.rocket_launch_rounded,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: AppSpacing.md.w),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Ready to Go',
                                          style: textTheme.titleSmall?.copyWith(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          'Fully RTL and LTR responsive experience optimized for any viewport.',
                                          style: textTheme.bodySmall?.copyWith(
                                            color: Colors.white.withValues(alpha: 0.7),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ).animate().fade(delay: 400.ms, duration: 600.ms).slideY(begin: 0.2),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Form Content Panel
          Expanded(
            flex: 9,
            child: Stack(
              children: [
                Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.xxl.w,
                      vertical: AppSpacing.xl.h,
                    ),
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 440),
                      child: child,
                    ),
                  ),
                ),
                if (showLanguageSelector)
                  Positioned(
                    top: AppSpacing.md.h,
                    right: context.locale.languageCode == 'ar' ? null : AppSpacing.md.w,
                    left: context.locale.languageCode == 'ar' ? AppSpacing.md.w : null,
                    child: buildLanguageToggle(),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LocaleButton extends StatelessWidget {
  const _LocaleButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colorScheme = theme.colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
        decoration: BoxDecoration(
          color: isSelected ? colorScheme.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: colorScheme.primary.withValues(alpha: 0.3),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? colorScheme.onPrimary : colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.bold,
            fontSize: 12.sp,
          ),
        ),
      ),
    );
  }
}
