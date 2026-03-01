import 'package:FAD/constants/app_colors.dart';
import 'package:FAD/features/common/app_spacing.dart';
import 'package:FAD/features/refer/presentation/screens/widget/refer_balance_tile.dart';
import 'package:FAD/features/refer/presentation/screens/widget/referral_container_tile.dart';
import 'package:FAD/features/refer/presentation/screens/widget/social_media_list.dart';
import 'package:flutter/material.dart';

class ReferDialog extends StatelessWidget {
  const ReferDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Dialog(
      insetPadding: EdgeInsets.zero,
      backgroundColor: Colors.transparent,
      child: Center(
        child: Container(
          width: screenWidth,
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ReferralContainerTile(),
                SizedBox(height: 16),
                MediaTile(
                  title: 'Share on platforms:    ',
                  icon: Icon(
                    Icons.share,
                    color: AppColors.primaryBlue,
                  ),
                ),
                VerticalSpacing(16),
                ReferBalanceTile(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
