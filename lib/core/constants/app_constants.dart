class AppConstants {
  AppConstants._();

  static const String appName = 'Harmony';

  static const String routeHome = '/';
  static const String routeHarmony = '/harmony';
  static const String routeShapes = '/shapes';
  static const String routeTimer = '/timer';

  static const String routeChordShapes = '/shapes/chord/:chord';
  static const String routeShapeDetails = '/shapes/detail/:id';
  static const String routeCreateShape = '/shapes/create/:chord';
  static const String routeEditShape = '/shapes/edit/:id';

  static const String routeLogin = '/login';
  static const String routeRegister = '/register';

  static const int strummingDelayMs = 55;

  static const int arpeggioDelayMs = 320;

  static const double wheelRadiusFactor = 0.36;

  static const double chordBubbleSize = 50;
}
