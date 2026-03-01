import 'package:FAD/constants/app_colors.dart';
import 'package:FAD/enum/the_states.dart';
import 'package:FAD/features/common/app_color_padded_container.dart';
import 'package:FAD/features/common/app_container.dart';
import 'package:FAD/features/common/app_error_widget.dart';
import 'package:FAD/features/common/app_loading_widget.dart';
import 'package:FAD/features/common/app_spacing.dart';
import 'package:FAD/features/home/presentation/controllers/home_controller.dart';
import 'package:FAD/features/home/presentation/screens/widget/video_player_container.dart';
import 'package:FAD/utlis/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AdWatchContainer extends StatefulWidget {
  const AdWatchContainer({super.key});

  @override
  State<AdWatchContainer> createState() => _AdWatchContainerState();
}

class _AdWatchContainerState extends State<AdWatchContainer> {
  @override
  void initState() {
    super.initState();
    _showSnackbarAfterDelay();
  }

  Future<void> _showSnackbarAfterDelay() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {});
  }

  final controller = Get.find<HomeController>();
  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        return AppContainer(
          padding: 16,
          child: Column(
            children: [
              const Row(
                children: [
                  Icon(
                    Icons.ondemand_video,
                    color: AppColors.primaryBlue,
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 8),
                    child: Text(
                      'Watch & Earn ',
                      style: AppTextStyles.large,
                    ),
                  ),
                ],
              ),
              const VerticalSpacing(12),
              FilterTitle(),
              const VerticalSpacing(12),
              controller.adState.value.whenOrElse(
                error: () => AppErrorWidget(
                  onTap: () async {
                    await controller.fetchAds();
                  },
                ),
                loading: () => const Center(
                  child: AppLoadingWidget.small(),
                ),
                orElse: () => SizedBox(
                  height: 200.h,
                  child: Obx(() {
                    final currentAds = controller.selectedIndex.value == 1
                        ? controller.adsVideoList
                        : controller.selectedIndex.value == 2
                            ? controller.adsImageList
                            : controller.adsList;
                    if (currentAds.isEmpty) {
                      return const Center(child: Text('No ads available'));
                    }
                    return controller.adsList.isNotEmpty
                        ? PageView.builder(
                            controller: controller.pageController,
                            allowImplicitScrolling: false,
                            physics: controller.isScrollEnabled.value
                                ? const ForwardOnlyScrollPhysics()
                                : const NeverScrollableScrollPhysics(),
                            itemCount: currentAds.length,
                            onPageChanged: (index) async {
                              final ad = currentAds[index];
                              if (ad != null) {
                                controller.adId.value =
                                    ad.id ?? controller.adsList.first?.id ?? 0;
                              }
                            },
                            itemBuilder: (context, index) {
                              final ad = currentAds[index];
                              if (ad == null) return const SizedBox();
                              final adUrl = ad.contentUrl!;
                              final isVideo = adUrl.isVideoUrl;
                              return Obx(() {
                                return Stack(
                                  alignment: AlignmentGeometry.center,
                                  children: [
                                    Padding(
                                      padding:
                                          const EdgeInsets.only(bottom: 12),
                                      child: isVideo
                                          ? VideoPlayerContainer(
                                              videoUrl: '$adUrl',
                                            )
                                          : ImageAdsView(adUrl: adUrl),
                                    ),
                                    if (!controller.isScrollEnabled.value &&
                                        controller.adsList.isNotEmpty)
                                      if (controller.isVideoPlaying.value ||
                                          !isVideo)
                                        Align(
                                          alignment: AlignmentGeometry.topRight,
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 6,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.blue.withAlpha(150),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Obx(
                                              () => Text(
                                                '${controller.countdown.value}s',
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                  ],
                                );
                              });
                            },
                          )
                        : const Center(child: Text('No ads available'));
                  }),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class FilterTitle extends StatefulWidget {
  const FilterTitle({super.key});

  @override
  State<FilterTitle> createState() => _FilterTitleState();
}

class _FilterTitleState extends State<FilterTitle> {
  final controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 32.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 3,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: InkWell(
              customBorder: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              onTap: () {
                controller.selectedIndex.value = index;
                if (controller.adsList.isNotEmpty &&
                    controller.adsImageList.isNotEmpty &&
                    controller.adsVideoList.isNotEmpty) {
                  controller.startTimer();
                  // controller.pageController.jumpToPage(0);
                }
              },
              child: Obx(() {
                final isSelectedIndex = controller.selectedIndex.value == index;
                return AppColorPaddedContainer(
                  horizontalPadding: 15,
                  borderColor: AppColors.primaryBlue,
                  color:
                      isSelectedIndex ? AppColors.primaryBlue : AppColors.white,
                  borderRadius: 16,
                  child: Center(
                    child: Text(
                      overflow: TextOverflow.ellipsis,
                      controller.filterTitleList[index],
                      style: AppTextStyles.small.copyWith(
                        color: isSelectedIndex
                            ? AppColors.white
                            : AppColors.primaryBlue,
                      ),
                    ),
                  ),
                );
              }),
            ),
          );
        },
      ),
    );
  }
}

extension MediaTypeChecker on String {
  bool get isVideoUrl {
    final videoExtensions = [
      '.mp4',
      '.mov',
      '.wmv',
      '.flv',
      '.avi',
      '.mkv',
      '.webm',
      '.m4v',
    ];
    return videoExtensions.any((ext) => toLowerCase().endsWith(ext));
  }
}

class ImageAdsView extends StatelessWidget {
  const ImageAdsView({super.key, required this.adUrl});
  final String adUrl;
  @override
  Widget build(BuildContext context) {
    return Image.network(
      '$adUrl',
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return const AppLoadingWidget.small();
      },
      errorBuilder: (context, error, stackTrace) => const Center(
        child: Text('Could not load ads'),
      ),
    );
  }
}

class ForwardOnlyScrollPhysics extends ScrollPhysics {
  const ForwardOnlyScrollPhysics({ScrollPhysics? parent})
      : super(parent: parent);

  @override
  ForwardOnlyScrollPhysics applyTo(ScrollPhysics? ancestor) {
    return ForwardOnlyScrollPhysics(parent: buildParent(ancestor));
  }

  @override
  double applyPhysicsToUserOffset(ScrollMetrics position, double offset) {
    // offset > 0  => dragging backward
    // offset < 0  => dragging forward
    if (offset > 0) {
      return 0; // block backward swipe
    }
    return offset;
  }
}
