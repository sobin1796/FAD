import 'package:FAD/core/preferences/preferences.dart';
import 'package:FAD/core/routes/app_routes.dart';
import 'package:FAD/extensions/string_extension.dart';
import 'package:FAD/features/common/app_scaffold.dart';
import 'package:FAD/features/common/app_spacing.dart';
import 'package:FAD/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Assets.images.splashImage.image(
                fit: BoxFit.fitHeight,
              ),
              Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                const SizedBox().animate(
                  onComplete: (controller) async {
                    await Future.delayed(const Duration(seconds: 1));
                    final accessToken = await Get.find<Preferences>()
                        .getString(Preference.accessToken);
                    Future.delayed(
                      Durations.long2,
                      () => accessToken.isNullOrEmpty()
                          ? Get.offNamed(AppRoutes.signIn)
                          : Get.offNamed(AppRoutes.homeScreen),
                    );
                  },
                ),
              ])
            ],
          )

          // Stack(
          //   alignment: Alignment.center,
          //   children: [
          //     Positioned.fill(
          //       top: 330.h,
          //       child: Column(
          //         children: [
          //           Expanded(
          //               child: Assets.images.splashImage
          //                   .image(fit: BoxFit.fitHeight, height: 729))
          //           //     Assets.images.fadLogo
          //           //         .svg(height: 120)
          //           //         .animate()
          //           //         .fadeIn(duration: 800.ms, curve: Curves.easeOut)
          //           //         .scale(
          //           //             begin: const Offset(0.8, 0.8),
          //           //             end: const Offset(1, 1),
          //           //             curve: Curves.easeOutBack),
          //           //     const VerticalSpacing(4),
          //           //     const Text(
          //           //       'Followers Advertisement Platform',
          //           //       style: TextStyle(
          //           //         fontSize: 14,
          //           //         fontWeight: FontWeight.bold,
          //           //         color: Colors.blue,
          //           //       ),
          //           //     )
          //           //         .animate(delay: 400.ms)
          //           //         .fadeIn(duration: 600.ms)
          //           //         .slideY(begin: 0.3, end: 0, curve: Curves.easeOut),
          //           //     const Text(
          //           //       'F.A.D',
          //           //       style: TextStyle(
          //           //         fontSize: 18,
          //           //         fontWeight: FontWeight.bold,
          //           //         color: Colors.blue,
          //           //       ),
          //           //     )
          //           //         .animate(delay: 700.ms)
          //           //         .fadeIn(duration: 600.ms)
          //           //         .slideY(begin: 0.3, end: 0, curve: Curves.easeOut),
          //         ],
          //       ),
          //     ),
          //     Column(
          //       mainAxisAlignment: MainAxisAlignment.center,
          //       children: [
          //         const SizedBox().animate(
          //           onComplete: (controller) async {
          //             await Future.delayed(const Duration(seconds: 1));
          //             final accessToken = await Get.find<Preferences>()
          //                 .getString(Preference.accessToken);
          //             // Future.delayed(
          //             //   Durations.long2,
          //             //   () => accessToken.isNullOrEmpty()
          //             //       ? Get.offNamed(AppRoutes.signIn)
          //             //       : Get.offNamed(AppRoutes.homeScreen),
          //             // );
          //           },
          //         ),
          //       ],
          //     ),
          //   ],
          // ),
          ),
    );
  }
}
