import 'package:duri/src/imports/core_imports.dart';
import 'package:duri/src/imports/packages_imports.dart';
import 'package:duri/src/features/auth/presentation/bloc/auth_bloc.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleSignUp() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    context.read<AuthBloc>().add(
          SignUpRequested(
            context: context,
            name: _nameController.text,
            email: _emailController.text,
            phone: _phoneController.text,
            password: _passwordController.text,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.select(
      (AuthBloc bloc) => bloc.state.isLoading,
    );
    final cs = context.theme.colorScheme;
    final tt = context.theme.textTheme;

    return WebResponsiveLayout(
      bannerTitle: 'auth.create_account'.tr(),
      bannerSubtitle: 'auth.create_account_subtitle'.tr(),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'auth.create_account'.tr(),
              style: tt.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: cs.onSurface,
              ),
            ),
            SizedBox(height: AppSpacing.xxl.h),
            AppTextField(
              controller: _nameController,
              enabled: !isLoading,
              label: 'auth.name'.tr(),
              prefixIcon: const Icon(Icons.person_outline),
              validator: (v) {
                if (AppUtils.isBlank(v)) {
                  return 'auth.name_required'.tr();
                }
                return null;
              },
            ),
            SizedBox(height: AppSpacing.md.h),
            AppTextField(
              controller: _phoneController,
              enabled: !isLoading,
              label: 'auth.phone'.tr(),
              prefixIcon: const Icon(Icons.phone_outlined),
              keyboardType: TextInputType.phone,
              validator: (v) {
                if (AppUtils.isBlank(v)) {
                  return 'auth.phone_required'.tr();
                }
                final regExp = RegExp(r'^\+?[1-9]\d{1,14}$');
                if (!regExp.hasMatch(v!.trim())) {
                  return 'auth.phone_invalid'.tr();
                }
                return null;
              },
            ),
            SizedBox(height: AppSpacing.md.h),
            AppTextField(
              controller: _emailController,
              enabled: !isLoading,
              label: 'auth.email'.tr(),
              prefixIcon: const Icon(Icons.email_outlined),
              keyboardType: TextInputType.emailAddress,
              validator: (v) {
                if (!AppUtils.isBlank(v) && !AppUtils.isValidEmail(v!)) {
                  return 'auth.email_invalid'.tr();
                }
                return null;
              },
            ),
            SizedBox(height: AppSpacing.md.h),
            AppTextField(
              controller: _passwordController,
              enabled: !isLoading,
              label: 'auth.password'.tr(),
              obscureText: _obscurePassword,
              prefixIcon: const Icon(Icons.lock_outline),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
              ),
              validator: (v) {
                if (AppUtils.isBlank(v)) {
                  return 'auth.password_required'.tr();
                }
                if (v!.length < 6) {
                  return 'auth.password_too_short'.tr();
                }
                return null;
              },
            ),
            SizedBox(height: AppSpacing.md.h),
            AppTextField(
              controller: _confirmPasswordController,
              enabled: !isLoading,
              label: 'auth.confirm_password'.tr(),
              obscureText: _obscurePassword,
              prefixIcon: const Icon(Icons.lock_outline),
              validator: (v) {
                if (AppUtils.isBlank(v)) {
                  return 'auth.confirm_password_required'.tr();
                }
                if (v != _passwordController.text) {
                  return 'auth.passwords_do_not_match'.tr();
                }
                return null;
              },
            ),
            SizedBox(height: AppSpacing.xl.h),
            AppButton(
              label: 'auth.create_account_button'.tr(),
              isLoading: isLoading,
              onPressed: isLoading ? null : _handleSignUp,
              width: ButtonSize.large,
              isFullWidth: true,
            ),
            SizedBox(height: AppSpacing.xl.h),
            InkWell(
              onTap: () {
                context.push(AppRoutes.login);
              },
              child: RichText(
                text: TextSpan(
                  text: 'auth.already_have_account'.tr(),
                  style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                  children: [
                    TextSpan(
                      text: 'auth.sign_in'.tr(),
                      style: TextStyle(
                        color: cs.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
