import 'dart:async';
import 'dart:io';
import 'package:FAD/enum/the_states.dart';
import 'package:FAD/features/home/data/model/ad_response.dart';
import 'package:FAD/features/home/data/model/post_ad_earn_param.dart';
import 'package:FAD/features/home/data/model/refer_response.dart';
import 'package:FAD/features/home/data/model/setting_response.dart';
import 'package:FAD/features/home/data/model/user_response.dart';
import 'package:FAD/features/home/data/source/home_remote_source.dart';
import 'package:FAD/features/home/presentation/screens/widget/ad_watch_container.dart';
import 'package:FAD/utlis/app_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  HomeController({required this.remoteSource});

  final HomeRemoteSource remoteSource;

  late TextEditingController searchTextEditingController;
  // UI Filters
  final selectedIndex = 0.obs;
  final filterTitleList = ['All', 'Videos', 'Images'].obs;

  // API Data
  Rx<SettingResponse?> settings = Rx<SettingResponse?>(null);
  RxList<AdResponse?> adsList = RxList<AdResponse?>([]);
  RxList<AdResponse?> adsImageList = RxList<AdResponse?>([]);
  RxList<AdResponse?> adsVideoList = RxList<AdResponse?>([]);
  RxList<ReferResponse?> referralResponse = RxList<ReferResponse?>([]);

  Rx<TheStates> state = TheStates.initial.obs;
  Rx<TheStates> adState = TheStates.initial.obs;
  Rx<TheStates> userState = TheStates.initial.obs;
  Rx<TheStates> referState = TheStates.initial.obs;
  Rx<TheStates> paymentState = TheStates.initial.obs;

  // User Data
  RxString profileName = ''.obs;
  RxInt currentBalance = 0.obs;
  RxInt totalEarnings = 0.obs;
  RxInt referalEarn = 0.obs;
  RxString profileUrl = ''.obs;
  RxInt adId = 0.obs;

  Rx<UserResponse?> userDetails = Rx<UserResponse?>(null);

  RxBool isVideoPlaying = false.obs;

  // Timer & Scroll
  var isScrollEnabled = false.obs;
  var countdown = 1.obs;
  PageController pageController = PageController();

  Timer? _timer; // <--- STABLE TIMER

  @override
  void onInit() {
    super.onInit();
    searchTextEditingController = TextEditingController();

    getUserDetails();
    fetchSettings();
    fetchAds();
    getReferral();
  }

  @override
  void dispose() {
    searchTextEditingController.dispose();
    pageController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  Future<void> startTimer({bool reset = true}) async {
    _timer?.cancel(); // stop any old timer
    isScrollEnabled.value = false;
    if (reset) {
      countdown.value = settings.value?.minViewDuration ?? 20;
    }

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (countdown.value <= 1) {
        isScrollEnabled.value = true;
        timer.cancel();
      } else {
        countdown.value--;
      }
    });
  }

  void pauseTimer() {
    _timer?.cancel();
  }

  void resetTimer() => startTimer();
  Future<void> deleteCurrentAd() async {
    final list = selectedIndex.value == 1
        ? adsVideoList
        : selectedIndex.value == 2
            ? adsImageList
            : adsList;

    if (list.isEmpty) return;

    final currentPage = pageController.page?.round() ?? 0;

    if (currentPage < 0 || currentPage >= list.length) return;

    final ad = list[currentPage];
    if (ad == null || ad.id == null) return;

    await removeWatchAd(id: ad.id!);

    final newLength = list.length;
    if (newLength == 0) return;

    final nextPage = currentPage >= newLength ? newLength - 1 : currentPage;

    pageController.jumpToPage(nextPage);
  }

  Future<void> fetchSettings() async {
    state.value = TheStates.loading;

    final result = await remoteSource.getSettings();
    result.fold(
      (l) {
        state.value = TheStates.error;
        AppUtils.showErrorSnackbar(message: l.message);
      },
      (r) {
        settings.value = r.data;
        state.value = TheStates.success;
      },
    );
  }

  Future<void> fetchAds() async {
    adState.value = TheStates.loading;

    final result = await remoteSource.getAds();
    result.fold(
      (l) {
        adState.value = TheStates.error;
        AppUtils.showErrorSnackbar(message: l.message);
      },
      (r) async {
        adsList.value = r.data ?? [];

        adsImageList.value = adsList
            .where((ad) => ad != null && !(ad.contentUrl?.isVideoUrl ?? false))
            .toList();

        adsVideoList.value = adsList
            .where((ad) => ad != null && (ad.contentUrl?.isVideoUrl ?? false))
            .toList();

        adState.value = TheStates.success;
        adId.value = adsList.first?.id ?? 0;
        startTimer();
      },
    );
  }

  Future<bool> postAdRevenue({required int id}) async {
    final v = settings.value;
    final result = await remoteSource.postAdRevenue(
      param: PostAdEarnParam(
        userId: userDetails.value?.id ?? 0,
        completionPercentage: 100,
        isCompleted: true,
        viewDuration: v?.minViewDuration ?? 20,
        fullDuration: 100,
        campaignId: id,
        ipAddress: '1.1.1.1',
        deviceType: Platform.isAndroid ? 'Android' : 'IOS',
      ),
    );
    return result.fold(
      (l) {
        AppUtils.showErrorSnackbar(message: l.message);
        return false;
      },
      (r) {
        final value = settings.value?.costPerView?.toInt() ?? 1;
        currentBalance.value += value;
        totalEarnings.value += value;
        return true;
      },
    );
  }

  Future<void> removeWatchAd({required int id}) async {
    final isSuccess = await postAdRevenue(id: id);
    if (isSuccess) {
      adsList.removeWhere((e) => e?.id == id);
      adsVideoList.removeWhere((e) => e?.id == id);
      adsImageList.removeWhere((e) => e?.id == id);
      adsList.refresh();
      adsVideoList.refresh();
      adsImageList.refresh();
    }
  }

  Future<void> getUserDetails() async {
    userState.value = TheStates.loading;

    final result = await remoteSource.getUserDetails();

    result.fold(
      (l) {
        userState.value = TheStates.error;
        AppUtils.showErrorSnackbar(message: l.message);
      },
      (r) {
        userDetails.value = r.data; // <-- only here

        userState.value = TheStates.success;

        final value = r.data; // <-- use this, NOT chained assignment
        currentBalance.value = value?.currentBalance.toInt() ?? 0;
        totalEarnings.value = value?.totalEarned.toInt() ?? 10;
        referalEarn.value = value?.referralsEarned.toInt() ?? 10;
        profileName.value = value?.name ?? '';
      },
    );
  }

  //referralResponse
  Future<void> getReferral() async {
    referState.value = TheStates.loading;
    final result = await remoteSource.getReferral();

    result.fold(
      (l) {
        referState.value = TheStates.error;
        AppUtils.showErrorSnackbar(message: l.message);
      },
      (r) {
        referralResponse.value = r.data ?? [];
        referState.value = TheStates.success;
      },
    );
  }

  Future<bool> payAmount({
    required int amount,
    required String method,
  }) async {
    paymentState.value = TheStates.loading;
    final result = await remoteSource.payAmount(
      amount: amount,
      method: method,
    );
    return result.fold(
      (l) async {
        paymentState.value = TheStates.error;
        AppUtils.showErrorSnackbar(message: l.message);
        return false;
      },
      (r) async {
        if (r.data as bool == true) {
          paymentState.value = TheStates.success;
          await getUserDetails();
          return true;
        } else {
          paymentState.value = TheStates.error;
          AppUtils.showErrorSnackbar(
            message: 'Insufficient Balance or something went wrong!',
          );

          return false;
        }
      },
    );
  }
}

extension StringToIntExtension on String? {
  int toInt({int defaultValue = 0}) {
    if (this == null) return defaultValue;

    final value = this!.trim();
    if (value.isEmpty) return defaultValue;

    // Try int
    final intVal = int.tryParse(value);
    if (intVal != null) return intVal;

    // Try double
    final doubleVal = double.tryParse(value);
    if (doubleVal != null) return doubleVal.toInt();

    return defaultValue;
  }
}
