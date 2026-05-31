import 'dart:math' as math;

import 'package:duri/src/imports/imports.dart';
import 'package:duri/src/core/i18n/locale_keys.g.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colors;
    final textDirection = context.locale.languageCode == 'ar'
        ? TextDirection.rtl
        : TextDirection.ltr;
    return Directionality(
      textDirection: textDirection,
      child: Scaffold(
        backgroundColor: colorScheme.surface,
        body: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 900;
            final content = isWide
                ? const Row(
                    children: [
                      Expanded(
                        flex: 7,
                        child: _BrandPanel(),
                      ),
                      Expanded(
                        flex: 3,
                        child: _LoginPanel(),
                      ),
                    ],
                  )
                : const SingleChildScrollView(
                    child: Column(
                      children: [
                        _BrandPanel(isCompact: true),
                        _LoginPanel(isCompact: true),
                      ],
                    ),
                  );

            return SafeArea(
              top: false,
              bottom: false,
              child: content,
            );
          },
        ),
      ),
    );
  }
}

class _BrandPanel extends StatelessWidget {
  const _BrandPanel({this.isCompact = false});

  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colors;
    final textTheme = context.textTheme;

    return ColoredBox(
      color: AppBrandColors.navy,
      child: SizedBox(
        width: double.infinity,
        height: isCompact ? null : double.infinity,
        child: CustomPaint(
          painter: const _DuriOrbitBackdrop(),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isCompact ? AppSpacing.xl : AppSpacing.xxxl,
              vertical: isCompact ? AppSpacing.xxl : AppSpacing.xxxl,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 420.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const _BrandLogo(),
                    SizedBox(height: AppSpacing.xl),
                    Text(
                      'home.app_name'.tr(),
                      textAlign: TextAlign.center,
                      style: textTheme.displaySmall?.copyWith(
                        color: colorScheme.onPrimary,
                        fontSize: 42.sp,
                        fontWeight: FontWeight.w900,
                        height: 1.1,
                      ),
                    ),
                    SizedBox(height: AppSpacing.md),
                    Text(
                      'home.app_tagline'.tr(),
                      textAlign: TextAlign.center,
                      style: textTheme.titleMedium?.copyWith(
                        color: colorScheme.onPrimary.withValues(alpha: 0.68),
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        height: 1.5,
                      ),
                    ),
                    SizedBox(height: AppSpacing.xxl),
                    _FeatureRow(
                      icon: Icons.schedule_rounded,
                      labelKey: 'home.feature_wait_times'.tr(),
                    ),
                    SizedBox(height: AppSpacing.lg),
                    _FeatureRow(
                      icon: Icons.notifications_active_rounded,
                      labelKey: 'home.feature_notifications'.tr(),
                    ),
                    SizedBox(height: AppSpacing.lg),
                    _FeatureRow(
                      icon: Icons.query_stats_rounded,
                      labelKey: 'home.feature_reports'.tr(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BrandLogo extends StatelessWidget {
  const _BrandLogo();

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colors;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: AppBorders.xl,
        boxShadow: [
          BoxShadow(
            color: colorScheme.secondary.withValues(alpha: 0.26),
            blurRadius: 52.r,
            spreadRadius: 4.r,
          ),
          BoxShadow(
            color: colorScheme.primary.withValues(alpha: 0.36),
            blurRadius: 38.r,
            offset: Offset(0, 14.h),
          ),
        ],
      ),
      child: _DuriMark(size: 120.r),
    );
  }
}

class _DuriMark extends StatelessWidget {
  const _DuriMark({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colors;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.primary,
        borderRadius: AppBorders.xl,
      ),
      child: SizedBox.square(
        dimension: size,
        child: CustomPaint(
          painter: _DuriMarkPainter(
            color: colorScheme.secondary,
            shadowColor: AppBrandColors.navy.withValues(alpha: 0.24),
          ),
        ),
      ),
    );
  }
}

class _DuriMarkPainter extends CustomPainter {
  const _DuriMarkPainter({
    required this.color,
    required this.shadowColor,
  });

  final Color color;
  final Color shadowColor;

  @override
  void paint(Canvas canvas, Size size) {
    final eyePaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final shadowPaint = Paint()
      ..color = shadowColor
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = size.width * 0.12;
    final smilePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = size.width * 0.12;

    final eyeSize = Size(size.width * 0.13, size.height * 0.23);
    final eyeRadius = Radius.circular(size.width * 0.018);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.33,
          size.height * 0.27,
          eyeSize.width,
          eyeSize.height,
        ),
        eyeRadius,
      ),
      eyePaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.55,
          size.height * 0.27,
          eyeSize.width,
          eyeSize.height,
        ),
        eyeRadius,
      ),
      eyePaint,
    );

    final smileRect = Rect.fromCenter(
      center: Offset(size.width * 0.5, size.height * 0.56),
      width: size.width * 0.5,
      height: size.height * 0.45,
    );
    canvas
      ..drawArc(
        smileRect.shift(Offset(0, size.height * 0.02)),
        0,
        math.pi,
        false,
        shadowPaint,
      )
      ..drawArc(smileRect, 0, math.pi, false, smilePaint);
  }

  @override
  bool shouldRepaint(covariant _DuriMarkPainter oldDelegate) {
    return color != oldDelegate.color || shadowColor != oldDelegate.shadowColor;
  }
}

class _DuriOrbitBackdrop extends CustomPainter {
  const _DuriOrbitBackdrop();

  @override
  void paint(Canvas canvas, Size size) {
    final bluePaint = Paint()
      ..color = AppBrandColors.brightBlue.withValues(alpha: 0.24)
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(size.shortestSide * 0.012, 4);
    final orangePaint = Paint()
      ..color = AppBrandColors.orange.withValues(alpha: 0.62)
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = math.max(size.shortestSide * 0.006, 2);

    final center = Offset(size.width * 0.52, size.height * 0.52);
    final orbit = Rect.fromCenter(
      center: center,
      width: size.width * 0.95,
      height: size.height * 0.38,
    );
    final innerOrbit = Rect.fromCenter(
      center: center,
      width: size.width * 0.58,
      height: size.height * 0.22,
    );

    canvas
      ..save()
      ..translate(center.dx, center.dy)
      ..rotate(-0.08)
      ..translate(-center.dx, -center.dy)
      ..drawArc(orbit, math.pi * 0.05, math.pi * 1.08, false, bluePaint)
      ..drawArc(orbit, math.pi * 0.12, math.pi * 0.98, false, orangePaint)
      ..drawArc(innerOrbit, math.pi * 1.08, math.pi * 0.82, false, orangePaint)
      ..restore();
  }

  @override
  bool shouldRepaint(covariant _DuriOrbitBackdrop oldDelegate) => false;
}

class _FeatureRow extends StatelessWidget {
  const _FeatureRow({
    required this.icon,
    required this.labelKey,
  });

  final IconData icon;
  final String labelKey;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colors;
    final textTheme = context.textTheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          labelKey.tr(),
          textAlign: TextAlign.end,
          style: textTheme.bodyLarge?.copyWith(
            color: colorScheme.onPrimary.withValues(alpha: 0.72),
            fontSize: 15.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(width: AppSpacing.md),
        DecoratedBox(
          decoration: BoxDecoration(
            color: AppBrandColors.deepBlue.withValues(alpha: 0.82),
            borderRadius: AppBorders.md,
          ),
          child: SizedBox.square(
            dimension: 44.r,
            child: Icon(
              icon,
              color: colorScheme.secondary,
              size: 20.sp,
            ),
          ),
        ),
      ],
    );
  }
}

class _LoginPanel extends StatefulWidget {
  const _LoginPanel({this.isCompact = false});

  final bool isCompact;

  @override
  State<_LoginPanel> createState() => _LoginPanelState();
}

class _LoginPanelState extends State<_LoginPanel> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      context.showSuccessSnackBar('home.login_disabled_message'.tr());
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colors;
    final textTheme = context.textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surface,
      ),
      child: SizedBox(
        width: double.infinity,
        height: widget.isCompact ? null : double.infinity,
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: widget.isCompact ? AppSpacing.xl : AppSpacing.xxl,
              vertical: widget.isCompact ? AppSpacing.xxl : AppSpacing.xl,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 400.w),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.waving_hand_rounded,
                          color: colorScheme.primary,
                          size: 26.sp,
                        ),
                        SizedBox(width: AppSpacing.sm),
                        Text(
                          'auth.log_in'.tr(),
                          textAlign: TextAlign.center,
                          style: textTheme.headlineSmall?.copyWith(
                            color: colorScheme.onSurface,
                            fontSize: 28.sp,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: AppSpacing.md),
                    Text(
                      'auth.log_in_subtitle'.tr(),
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        fontSize: 14.sp,
                      ),
                    ),
                    SizedBox(height: AppSpacing.xl),
                    _CredentialInput(
                      controller: _emailController,
                      labelKey: 'auth.email'.tr(),
                      hintKey: 'auth.email_hint'.tr(),
                      icon: Icons.mail_rounded,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        final text = value?.trim() ?? '';
                        if (text.isEmpty) {
                          return 'auth.email_required'.tr();
                        }
                        if (!text.contains('@')) {
                          return 'auth.email_invalid'.tr();
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: AppSpacing.lg),
                    _CredentialInput(
                      controller: _passwordController,
                      labelKey: 'auth.password'.tr(),
                      hintKey: 'auth.password_hint'.tr(),
                      icon: Icons.lock_rounded,
                      obscureText: true,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _submit(),
                      validator: (value) {
                        if ((value ?? '').isEmpty) {
                          return 'auth.password_required'.tr();
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: AppSpacing.xl),
                    AppButton(
                      label: 'auth.log_in'.tr(),
                      onPressed: _submit,
                      height: ButtonSize.large,
                      isFullWidth: true,
                      prefixIcon: Icon(
                        Icons.login_rounded,
                        color: colorScheme.onPrimary,
                        size: 20.sp,
                      ),
                    ),
                    SizedBox(height: AppSpacing.xxl),
                    Text(
                      'auth.rights'.tr(),
                      textAlign: TextAlign.center,
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant
                            .withValues(alpha: 0.72),
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CredentialInput extends StatelessWidget {
  const _CredentialInput({
    required this.controller,
    required this.labelKey,
    required this.hintKey,
    required this.icon,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
    this.validator,
    this.onFieldSubmitted,
  });

  final TextEditingController controller;
  final String labelKey;
  final String hintKey;
  final IconData icon;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool obscureText;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onFieldSubmitted;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colors;
    final textTheme = context.textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          labelKey.tr(),
          textAlign: TextAlign.end,
          style: textTheme.labelLarge?.copyWith(
            color: colorScheme.onSurface,
            fontSize: 14.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(height: AppSpacing.sm),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          obscureText: obscureText,
          validator: validator,
          onFieldSubmitted: onFieldSubmitted,
          textAlign: TextAlign.end,
          decoration: InputDecoration(
            hintText: hintKey.tr(),
            suffixIcon: Icon(
              icon,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}
