import 'package:FAD/core/routes/app_routes.dart';
import 'package:FAD/core/theme/app_theme.dart';
import 'package:FAD/gen/assets.gen.dart';
import 'package:FAD/utlis/app_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/route_manager.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        // precacheImage(Assets.images.splashImage.provider(), context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => AppUtils.unfocusKeyboard(context),
      child: ScreenUtilInit(
        designSize: const Size(402, 874),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return GetMaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.appTheme(context),
            getPages: AppRoutes.appPages,
            initialRoute: AppRoutes.splash,
            home: child,
            defaultTransition: Transition.fadeIn,
          );
        },
      ),
    );
  }
}
