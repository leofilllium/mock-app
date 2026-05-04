import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../bloc/auth_bloc.dart';
import '../widgets/or_divider.dart';
import '../widgets/social_buttons.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});
  static const String routeName = '/sign-up';

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthBloc>().add(
      AuthEvent.signUpRequested(
        fullName: _nameController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text,
      ),
    );
  }

  String _errorMessage(AuthErrorKind kind, AppLocalizations l) =>
      switch (kind) {
        AuthErrorKind.invalidCredentials => l.authErrorInvalidCredentials,
        AuthErrorKind.network => l.authErrorNetwork,
        AuthErrorKind.sessionExpired => l.authSessionExpired,
        AuthErrorKind.unknown => l.authErrorUnknown,
      };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return BlocConsumer<AuthBloc, AuthState>(
      listenWhen: (prev, curr) =>
          curr is AuthUnauthenticated && curr.errorKind != null,
      listener: (context, state) {
        if (state is AuthUnauthenticated && state.errorKind != null) {
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(content: Text(_errorMessage(state.errorKind!, l))),
            );
        }
      },
      builder: (context, state) {
        final loading = state is AuthAuthenticating;
        return Scaffold(
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 48, 24, 32),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          l.appName.toUpperCase(),
                          style: theme.textTheme.labelMedium,
                        ),
                        const SizedBox(height: 24),
                        Text(
                          l.authSignUpTitle,
                          style: theme.textTheme.displayMedium,
                        ),
                        const SizedBox(height: 32),
                        AppTextField(
                          label: l.authNameLabel,
                          controller: _nameController,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.name],
                          enabled: !loading,
                          validator: (v) => Validators.isNonEmpty(v ?? '')
                              ? null
                              : l.authValidationNameRequired,
                        ),
                        const SizedBox(height: 18),
                        AppTextField(
                          label: l.authEmailLabel,
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.email],
                          enabled: !loading,
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) {
                              return l.authValidationEmailRequired;
                            }
                            if (!Validators.isEmail(v)) {
                              return l.authValidationEmailInvalid;
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 18),
                        AppTextField(
                          label: l.authPasswordLabel,
                          controller: _passwordController,
                          obscure: true,
                          textInputAction: TextInputAction.done,
                          autofillHints: const [AutofillHints.newPassword],
                          enabled: !loading,
                          validator: (v) {
                            if (v == null || v.isEmpty) {
                              return l.authValidationPasswordRequired;
                            }
                            if (!Validators.isPasswordStrongEnough(v)) {
                              return l.authValidationPasswordTooShort;
                            }
                            return null;
                          },
                          onSubmitted: (_) => _submit(),
                        ),
                        const SizedBox(height: 24),
                        AppButton(
                          label: l.authSignUpCta,
                          loading: loading,
                          onPressed: _submit,
                        ),
                        const SizedBox(height: 20),
                        OrDivider(label: l.authOrDivider),
                        const SizedBox(height: 20),
                        SocialButtons(
                          googleLabel: l.authContinueWithGoogle,
                          appleLabel: l.authContinueWithApple,
                          disabled: loading,
                          onGoogle: () => context.read<AuthBloc>().add(
                            const AuthEvent.googleSignInRequested(),
                          ),
                          onApple: () => context.read<AuthBloc>().add(
                            const AuthEvent.appleSignInRequested(),
                          ),
                        ),
                        const SizedBox(height: 28),
                        Center(
                          child: TextButton(
                            onPressed: loading
                                ? null
                                : () => context.go('/sign-in'),
                            child: Text(l.authSwitchToSignIn),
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
      },
    );
  }
}
