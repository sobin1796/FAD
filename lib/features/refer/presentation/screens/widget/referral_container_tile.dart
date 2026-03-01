import 'package:FAD/constants/app_colors.dart';
import 'package:FAD/features/common/app_inkwell.dart';
import 'package:FAD/features/common/app_spacing.dart';
import 'package:FAD/features/common/app_text_form_field.dart';
import 'package:FAD/features/home/presentation/controllers/home_controller.dart';
import 'package:FAD/utlis/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

class ReferralContainerTile extends GetView<HomeController> {
  const ReferralContainerTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Refer & Earn',
              style: AppTextStyles.large
                  .copyWith(fontWeight: FontWeight.w800, fontSize: 20),
            ),
            const Spacer(),
            AppInkwell(
              onTap: () {
                Navigator.pop(context);
              },
              child: const Icon(
                Icons.close,
                size: 25,
                color: AppColors.darkGray,
              ),
            ),
          ],
        ),
        const VerticalSpacing(12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 246, 245, 245),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Your Refferral Link',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.darkGray,
                ),
              ),
              const VerticalSpacing(8),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 40,
                      child: AppTextFormField(
                        isReadOnly: true,
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                        borderWidth: 0,
                        hintText:
                            'https://earnfromfad.com/login?ref=${controller.userDetails.value?.id}',
                      ),
                    ),
                  ),
                  const HorizontalSpacing(8),
                  InkWell(
                    splashFactory: NoSplash.splashFactory,
                    highlightColor: Colors.transparent,
                    onTap: () {
                      Clipboard.setData(
                        ClipboardData(
                          text:
                              'https://earnfromfad.com/login?ref=${controller.userDetails.value?.id}',
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF7B2FF7), Color(0xFF9B6DFF)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        color: const Color.fromARGB(255, 212, 176, 225),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      padding: const EdgeInsets.all(8),
                      child: const Center(
                        child: Icon(
                          Icons.copy,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
