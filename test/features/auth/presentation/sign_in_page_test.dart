import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mock_app/core/errors/failures.dart';
import 'package:mock_app/features/auth/domain/entities/auth_session.dart';
import 'package:mock_app/features/auth/domain/usecases/restore_session.dart';
import 'package:mock_app/features/auth/domain/usecases/sign_in_with_apple.dart';
import 'package:mock_app/features/auth/domain/usecases/sign_in_with_email.dart';
import 'package:mock_app/features/auth/domain/usecases/sign_in_with_google.dart';
import 'package:mock_app/features/auth/domain/usecases/sign_out.dart';
import 'package:mock_app/features/auth/domain/usecases/sign_up_with_email.dart';
import 'package:mock_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:mock_app/features/auth/presentation/pages/sign_in_page.dart';
import 'package:mock_app/l10n/generated/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockSignIn extends Mock implements SignInWithEmail {}

class _MockSignUp extends Mock implements SignUpWithEmail {}

class _MockSignInGoogle extends Mock implements SignInWithGoogle {}

class _MockSignInApple extends Mock implements SignInWithApple {}

class _MockSignOut extends Mock implements SignOut {}

class _MockRestore extends Mock implements RestoreSession {}

class _FakeSignInParams extends Fake implements SignInWithEmailParams {}

Widget _harness(AuthBloc bloc) {
  final router = GoRouter(
    initialLocation: '/sign-in',
    routes: [
      GoRoute(path: '/sign-in', builder: (_, _) => const SignInPage()),
      GoRoute(
        path: '/sign-up',
        builder: (_, _) => const Scaffold(body: Text('signup')),
      ),
    ],
  );
  return BlocProvider<AuthBloc>.value(
    value: bloc,
    child: MaterialApp.router(
      routerConfig: router,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    ),
  );
}

void main() {
  late _MockSignIn signIn;
  late AuthBloc bloc;

  setUpAll(() => registerFallbackValue(_FakeSignInParams()));

  setUp(() {
    signIn = _MockSignIn();
    when(() => signIn(any())).thenAnswer(
      (_) async =>
          const Left<Failure, AuthSession>(InvalidCredentialsFailure()),
    );
    bloc = AuthBloc(
      restoreSession: _MockRestore(),
      signInWithEmail: signIn,
      signUpWithEmail: _MockSignUp(),
      signInWithGoogle: _MockSignInGoogle(),
      signInWithApple: _MockSignInApple(),
      signOut: _MockSignOut(),
    );
  });

  tearDown(() => bloc.close());

  testWidgets('shows validation errors when fields are empty', (tester) async {
    await tester.pumpWidget(_harness(bloc));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Sign in').last);
    await tester.pumpAndSettle();

    expect(find.text('Email is required.'), findsOneWidget);
    expect(find.text('Password is required.'), findsOneWidget);
    verifyNever(() => signIn(any()));
  });

  testWidgets('dispatches SignInWithEmailParams with trimmed email', (
    tester,
  ) async {
    await tester.pumpWidget(_harness(bloc));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextFormField).first,
      '  hello@example.com  ',
    );
    await tester.enterText(find.byType(TextFormField).last, 'super-secret');
    await tester.tap(find.text('Sign in').last);
    await tester.pump();

    final captured =
        verify(() => signIn(captureAny())).captured.single
            as SignInWithEmailParams;
    expect(captured.email, 'hello@example.com');
    expect(captured.password, 'super-secret');
  });
}
