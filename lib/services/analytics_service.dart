import 'package:firebase_analytics/firebase_analytics.dart';

class AnalyticsService {
  AnalyticsService(this._analytics);

  final FirebaseAnalytics _analytics;

  FirebaseAnalyticsObserver get observer {
    return FirebaseAnalyticsObserver(analytics: _analytics);
  }

  Future<void> logAppOpen() {
    return _analytics.logAppOpen();
  }

  Future<void> logScreen(String screenName) {
    return _analytics.logScreenView(screenName: screenName);
  }
}
