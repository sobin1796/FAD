import 'package:FAD/core/build_variants/app_environment_enum.dart';

class AppConfiguration {
  const AppConfiguration({
    required this.baseUrl,
    required this.appEnvironment,
  });
  final String baseUrl;

  final AppEnvironment appEnvironment;

  static const development = AppConfiguration(
    baseUrl: 'https://api.earnfromFAD.com/api/',
    appEnvironment: AppEnvironment.development,
  );

  static const production = AppConfiguration(
    baseUrl: 'https://api.earnfromFAD.com/api/',
    appEnvironment: AppEnvironment.production,
  );
  static const staging = AppConfiguration(
    baseUrl: 'https://api.earnfromfad.com/api/',
    appEnvironment: AppEnvironment.staging,
  );
}
