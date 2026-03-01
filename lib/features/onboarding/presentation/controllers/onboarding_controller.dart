import 'package:FAD/features/onboarding/data/source/onboarding_remote_source.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {
  OnboardingController({required this.remoteSource});
  final OnboardingRemoteSource remoteSource;
}
