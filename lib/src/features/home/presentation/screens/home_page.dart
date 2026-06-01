import 'dart:math' as math;

import 'package:duri/src/features/auth/domain/entities/user.dart';
import 'package:duri/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:duri/src/features/auth/presentation/bloc/session_bloc.dart';
import 'package:duri/src/imports/imports.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colors;
    final sessionState = context.watch<SessionBloc>().state;
    final user = sessionState.user;
    final isAuthenticated = sessionState.status == SessionStatus.authenticated;

    final textDirection = context.locale.languageCode == 'ar'
        ? TextDirection.rtl
        : TextDirection.ltr;
    return Directionality(
      textDirection: textDirection,
      child: Scaffold(
        backgroundColor: colorScheme.surface,
        body: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 950;
            final content = isWide
                ? Row(
                    children: context.locale.languageCode == 'ar'
                        ? [
                            Expanded(
                              flex: 3,
                              child: isAuthenticated
                                  ? _ProfilePanel(user: user!)
                                  : const _LoginPanel(),
                            ),
                            const Expanded(
                              flex: 7,
                              child: _BrandPanel(),
                            ),
                          ]
                        : [
                            const Expanded(
                              flex: 7,
                              child: _BrandPanel(),
                            ),
                            Expanded(
                              flex: 3,
                              child: isAuthenticated
                                  ? _ProfilePanel(user: user!)
                                  : const _LoginPanel(),
                            ),
                          ],
                  )
                : SingleChildScrollView(
                    child: Column(
                      children: [
                        const _BrandPanel(isCompact: true),
                        if (isAuthenticated)
                          _ProfilePanel(user: user!)
                        else
                          const _LoginPanel(isCompact: true),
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
                  //   crossAxisAlignment: CrossAxisAlignment.start,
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
                    const _FeatureRow(
                      icon: Icons.schedule_rounded,
                      labelKey: 'home.feature_wait_times',
                    ),
                    SizedBox(height: AppSpacing.lg),
                    const _FeatureRow(
                      icon: Icons.notifications_active_rounded,
                      labelKey: 'home.feature_notifications',
                    ),
                    SizedBox(height: AppSpacing.lg),
                    const _FeatureRow(
                      icon: Icons.query_stats_rounded,
                      labelKey: 'home.feature_reports',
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
    final isArabic = context.locale.languageCode == 'ar';
    final logoPath =
        isArabic ? 'assets/images/logo_ar.png' : 'assets/images/logo_en.png';

    return Image.asset(
      logoPath,
      width: 150.r,
      height: 150.r,
      fit: BoxFit.contain,
    );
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
      children: [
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
        SizedBox(width: AppSpacing.md),
        Text(
          labelKey.tr(),
          textAlign: TextAlign.end,
          style: textTheme.bodyLarge?.copyWith(
            color: colorScheme.onPrimary.withValues(alpha: 0.72),
            fontSize: 15.sp,
            fontWeight: FontWeight.w600,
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
    if (!(_formKey.currentState?.validate() ?? false)) return;

    context.read<AuthBloc>().add(
          LoginRequested(
            context: context,
            email: _emailController.text,
            password: _passwordController.text,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.select(
      (AuthBloc bloc) => bloc.state.isLoading,
    );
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
                      enabled: !isLoading,
                      labelKey: 'auth.email',
                      hintKey: 'home.email_hint',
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
                      enabled: !isLoading,
                      labelKey: 'auth.password',
                      hintKey: 'home.password_hint',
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
                      isLoading: isLoading,
                      onPressed: isLoading ? null : _submit,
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
                      'home.rights'.tr(),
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
    this.enabled = true,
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
  final bool enabled;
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
          enabled: enabled,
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

class _ProfilePanel extends StatelessWidget {
  const _ProfilePanel({required this.user});

  final AppUser user;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colors;
    final textTheme = context.textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surface,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.xxl,
          vertical: AppSpacing.xl,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 400.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CircleAvatar(
                  radius: 50.r,
                  backgroundColor: colorScheme.primary.withValues(alpha: 0.1),
                  child: Icon(
                    Icons.person_rounded,
                    size: 50.sp,
                    color: colorScheme.primary,
                  ),
                ).animate().scale(duration: 400.ms, curve: Curves.easeOutBack),
                SizedBox(height: AppSpacing.xl),
                Text(
                  'home.welcome_title'.tr(),
                  textAlign: TextAlign.center,
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: AppSpacing.sm),
                Text(
                  user.name ?? user.email,
                  textAlign: TextAlign.center,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                  ),
                ),
                SizedBox(height: AppSpacing.xxl),
                Container(
                  padding: EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest.withValues(
                      alpha: 0.5,
                    ),
                    borderRadius: AppBorders.lg,
                    border: Border.all(
                      color: colorScheme.outlineVariant.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Column(
                    children: [
                      _ProfileRow(
                        label: 'Email',
                        value: user.email,
                        icon: Icons.email_outlined,
                      ),
                      Divider(height: AppSpacing.lg),
                      _ProfileRow(
                        label: 'User ID',
                        value: user.id,
                        icon: Icons.fingerprint_rounded,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: AppSpacing.xxl),
                AppButton(
                  label: 'Sign Out',
                  height: ButtonSize.large,
                  isFullWidth: true,
                  prefixIcon: Icon(
                    Icons.logout_rounded,
                    color: colorScheme.onPrimary,
                    size: 20.sp,
                  ),
                  onPressed: () {
                    context.read<SessionBloc>().add(
                          const SessionLogoutRequested(),
                        );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileRow extends StatelessWidget {
  const _ProfileRow({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colors;
    final textTheme = context.textTheme;

    return Row(
      children: [
        Icon(icon, color: colorScheme.onSurfaceVariant, size: 20.sp),
        SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              Text(
                value,
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
