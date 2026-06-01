import 'package:duri/src/imports/core_imports.dart';
import 'package:duri/src/imports/packages_imports.dart';
import 'package:duri/src/features/auth/presentation/bloc/auth_bloc.dart';

/// A stateful form component that handles user email and password inputs,
/// validation, remember-me state, and login action.
class LoginForm extends StatefulWidget {
  /// Creates a [LoginForm] widget.
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _rememberMe = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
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
    final isLoading = context.select((AuthBloc bloc) => bloc.state.isLoading);
    final cs = context.theme.colorScheme;
    final tt = context.theme.textTheme;

    return Form(
      key: _formKey,
      child: Column(
        children: [
          AppTextField(
            controller: _emailController,
            enabled: !isLoading,
            label: 'auth.email'.tr(),
            prefixIcon: const Icon(Icons.email_outlined),
            validator: (v) {
              if (AppUtils.isBlank(v)) {
                return 'auth.email_required'.tr();
              }
              if (!AppUtils.isValidEmail(v!)) {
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
                  _obscurePassword ? Icons.visibility_off : Icons.visibility),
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
          SizedBox(height: AppSpacing.sm.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                spacing: 5.w,
                children: [
                  SizedBox(
                    width: 20.w,
                    height: 20.h,
                    child: Checkbox(
                      value: _rememberMe,
                      onChanged: isLoading
                          ? null
                          : (value) {
                              if (value != null) {
                                setState(() => _rememberMe = value);
                              }
                            },
                    ),
                  ),
                  Text(
                    'auth.remember_me'.tr(),
                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                  ),
                ],
              ),
              TextButton(
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                ),
                onPressed: isLoading
                    ? null
                    : () {
                        context.push(AppRoutes.forgotPassword);
                      },
                child: Text(
                  'auth.forgot_password'.tr(),
                  style: tt.bodySmall?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.lg.h),
          AppButton(
            label: 'Sign In',
            isLoading: isLoading,
            onPressed: isLoading ? null : _handleLogin,
            width: ButtonSize.large,
            isFullWidth: false,
          ),
        ],
      ),
    );
  }
}
