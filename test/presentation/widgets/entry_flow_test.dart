import 'dart:convert';

import 'package:book_drive_car/core/di/injection_container.dart';
import 'package:book_drive_car/core/storage/user_local_storage.dart';
import 'package:book_drive_car/features/auth/domain/usecases/send_otp.dart';
import 'package:book_drive_car/features/auth/presentation/bloc/login_bloc.dart';
import 'package:book_drive_car/features/auth/presentation/bloc/send_otp_bloc.dart';
import 'package:book_drive_car/features/auth/presentation/view/login_screen.dart';
import 'package:book_drive_car/features/auth/presentation/view/register_screen.dart';
import 'package:book_drive_car/features/onboarding/data/onboarding_page_data.dart';
import 'package:book_drive_car/features/onboarding/presentation/view/onboarding_screen.dart';
import 'package:book_drive_car/features/splash/presentation/view/splash_screen.dart';
import 'package:book_drive_car/features/welcome/presentation/view/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mocktail/mocktail.dart';
import '../../helpers/test_helper.dart';

late final ByteData font;

// Use a bundled font for navigation tests without downloading Google Fonts.
Future<void> prepareScreen(WidgetTester tester, Widget home) async {
  await tester.binding.setSurfaceSize(const Size(430, 932));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  final manifest = {
    for (final family in ['Sora', 'Inter', 'JetBrainsMono'])
      for (final weight in [
        'Regular',
        'Medium',
        'SemiBold',
        'Bold',
        'ExtraBold',
        'Black',
      ])
        'fonts/$family-$weight.ttf': <Object>[],
  };
  tester.binding.defaultBinaryMessenger.setMockMessageHandler(
    'flutter/assets',
    (message) async {
      final asset = utf8.decode(
        message!.buffer.asUint8List(
          message.offsetInBytes,
          message.lengthInBytes,
        ),
      );
      if (asset == 'AssetManifest.bin') {
        return const StandardMessageCodec().encodeMessage(manifest);
      }
      if (manifest.containsKey(asset)) return font;
      return null;
    },
  );
  await tester.pumpWidget(MaterialApp(home: home));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    font = await rootBundle.load('assets/fonts/arialbd.ttf');
  });
  late MockUserLocalStorage storage;
  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    storage = MockUserLocalStorage();
    sl.registerSingleton<UserLocalStorage>(storage);
    sl.registerFactory<LoginBloc>(() => LoginBloc(MockLoginUseCase(), storage));
    sl.registerFactory<SendOtpBloc>(
      () => SendOtpBloc(SendOtp(MockAuthRepository())),
    );
    when(storage.isLoggedIn).thenAnswer((_) async => false);
    when(storage.markWelcomeSeen).thenAnswer((_) async {});
  });
  tearDown(() async {
    GoogleFonts.config.allowRuntimeFetching = true;
    await sl.reset();
  });

  for (final seen in [false, true]) {
    testWidgets(
      'Splash routes signed-out users by welcome history (seen: $seen)',
      (tester) async {
        when(storage.hasSeenWelcome).thenAnswer((_) async => seen);
        await prepareScreen(tester, const SplashScreen());
        await tester.pump(const Duration(milliseconds: 1500));
        expect(find.byType(SplashScreen), findsOneWidget);
        verifyNever(storage.isLoggedIn);
        await tester.pump(const Duration(milliseconds: 100));
        await tester.pumpAndSettle();
        expect(
          find.byType(seen ? LoginScreen : OnboardingScreen),
          findsOneWidget,
        );
        expect(find.byType(SplashScreen), findsNothing);
        verify(storage.hasSeenWelcome).called(1);
      },
    );
  }

  testWidgets('Onboarding advances to last page before saving completion', (
    tester,
  ) async {
    await prepareScreen(tester, const OnboardingScreen());
    for (var i = 1; i < onboardingPages.length; i++) {
      await tester.tap(find.text('Tiếp tục'));
      await tester.pumpAndSettle();
    }
    verifyNever(storage.markWelcomeSeen);
    await tester.tap(find.text('Bắt đầu ngay'));
    await tester.pumpAndSettle();
    verify(storage.markWelcomeSeen).called(1);
    expect(find.byType(LoginScreen), findsOneWidget);
  });

  testWidgets('Skip records onboarding once and replaces the route', (
    tester,
  ) async {
    await prepareScreen(tester, const OnboardingScreen());
    await tester.tap(find.text('Bỏ qua'));
    await tester.pumpAndSettle();
    verify(storage.markWelcomeSeen).called(1);
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(
      tester.state<NavigatorState>(find.byType(Navigator)).canPop(),
      isFalse,
    );
  });

  for (final register in [false, true]) {
    testWidgets(
      'Welcome opens the selected form and supports back (register: $register)',
      (tester) async {
        await prepareScreen(tester, const WelcomeScreen());
        await tester.pumpAndSettle();
        final button = find.text(
          register ? 'Tạo tài khoản mới' : 'Đăng nhập vào tài khoản',
        );
        await tester.ensureVisible(button);
        await tester.tap(button);
        await tester.pumpAndSettle();
        expect(
          find.byType(register ? RegisterScreen : LoginScreen),
          findsOneWidget,
        );
        tester.state<NavigatorState>(find.byType(Navigator)).pop();
        await tester.pumpAndSettle();
        expect(find.byType(WelcomeScreen), findsOneWidget);
      },
    );
  }
}
