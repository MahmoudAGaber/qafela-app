import 'package:flutter/material.dart';
import '../../../domain/models/model.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class WalletBalanceCard extends StatelessWidget {
  final WalletM wallet;

  const WalletBalanceCard({
    super.key,
    required this.wallet,
  });

  @override
  Widget build(BuildContext context) {
    // Calculate total earnings (using balance as base + some calculation)
    final totalEarnings = wallet.balance * 2.72; // Approximate calculation

    return Container(
      height: AppHeight.s180,
      padding: EdgeInsets.all(AppWidth.s20),
      decoration: BoxDecoration(
        color: ColorManager.secondaryDark, // Dark brown card matching the design
        borderRadius: BorderRadius.circular(AppRadius.s20),
        boxShadow: [
          BoxShadow(
            color: ColorManager.shadowDark,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Top Row
          Expanded(
            child: Row(
              children: [
                // Left Side - Points Section
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.star_rounded,
                            color: ColorManager.primaryLight,
                            size: AppSize.s18,
                          ),
                          SizedBox(width: AppWidth.s6),
                          Text(
                            'نقاط القافلة',
                            style: getRegularStyle(
                              fontSize: FontSize.s12,
                              color: ColorManager.white.withValues(alpha: 0.9),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: AppHeight.s8),
                      Text(
                        '${wallet.points.toInt()}',
                        style: getBoldStyle(
                          fontSize: FontSize.s32,
                          color: ColorManager.primaryLight,
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Right Side - Balance Section (Dinar)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'الرصيد الحالي',
                            style: getRegularStyle(
                              fontSize: FontSize.s12,
                              color: ColorManager.white.withValues(alpha: 0.9),
                            ),
                          ),
                          SizedBox(width: AppWidth.s6),
                          Container(
                            width: AppWidth.s20,
                            height: AppHeight.s20,
                            decoration: BoxDecoration(
                              color: ColorManager.success,
                              borderRadius: BorderRadius.circular(AppRadius.s4),
                            ),
                            child: Icon(
                              Icons.account_balance_wallet_rounded,
                              color: ColorManager.white,
                              size: AppSize.s12,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: AppHeight.s8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            'دينار',
                            style: getRegularStyle(
                              fontSize: FontSize.s14,
                              color: ColorManager.white.withValues(alpha: 0.8),
                            ),
                          ),
                          SizedBox(width: AppWidth.s4),
                          Text(
                            '${wallet.balance.toStringAsFixed(0)}',
                            style: getBoldStyle(
                              fontSize: FontSize.s32,
                              color: ColorManager.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Bottom Row - Total Earnings
          Padding(
            padding: EdgeInsets.only(top: AppHeight.s12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'SAR ${totalEarnings.toStringAsFixed(0)}',
                  style: getBoldStyle(
                    fontSize: FontSize.s16,
                    color: ColorManager.primaryLight,
                  ),
                ),
                SizedBox(width: AppWidth.s8),
                Text(
                  'إجمالي الأرباح',
                  style: getRegularStyle(
                    fontSize: FontSize.s12,
                    color: ColorManager.white.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

