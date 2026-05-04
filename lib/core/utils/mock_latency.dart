import 'dart:math';

import '../constants/app_constants.dart';
import '../errors/exceptions.dart';

class MockLatency {
  MockLatency._();

  static final Random _rng = Random();

  static Future<void> simulate() {
    final extra = _rng.nextInt(AppConstants.mockMaxLatencyJitterMs);
    return Future<void>.delayed(
      Duration(milliseconds: AppConstants.mockMinLatencyMs + extra),
    );
  }

  static void maybeFail() {
    if (_rng.nextDouble() < AppConstants.mockFailureRate) {
      throw const NetworkException('Simulated mock network failure.');
    }
  }
}
