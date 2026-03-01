import 'package:FAD/constants/app_colors.dart';
import 'package:FAD/features/common/app_spacing.dart';
import 'package:FAD/features/home/presentation/controllers/home_controller.dart';
import 'package:FAD/features/wallet/presentation/screens/balance_tile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WalletBalanceDetails extends GetView<HomeController> {
  const WalletBalanceDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 25),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.primaryBlue,
                AppColors.primaryBlue.withAlpha(60),
              ],
            ),
          ),
          child: Column(
            children: [
              Text(
                controller.currentBalance.value.toString().toFixedString(2),
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w600,
                  color: AppColors.white,
                ),
              ),
              const Text(
                'ADES Balance',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.whiteGrey,
                ),
              ),
            ],
          ),
        ),
        const VerticalSpacing(12),
        Row(
          children: [
            Expanded(
              child: BalanceTile(
                title: 'Total Earned',
                subTitle:
                    '${controller.totalEarnings.value.toString().toFixedString(1)}',
              ),
            ),
            const HorizontalSpacing(8),
            Expanded(
              child: BalanceTile(
                title: 'From Referrals',
                subTitle:
                    '${controller.referalEarn.value.toString().toFixedString(1)}',
              ),
            ),
          ],
        ),
      ],
    );
  }
}

extension StringNumExtension on String {
  /// Converts a numeric string to a fixed decimal string.
  /// Returns '0.00' if the string is not a valid number.
  String toFixedString(int decimalPlaces) {
    final numValue = num.tryParse(this);
    if (numValue == null) return '0.00';
    return numValue.toStringAsFixed(decimalPlaces);
  }
}
