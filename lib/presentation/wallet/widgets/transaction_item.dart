import 'package:flutter/material.dart';
import '../../../domain/models/model.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class TransactionItem extends StatelessWidget {
  final TransactionM transaction;

  const TransactionItem({
    super.key,
    required this.transaction,
  });

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final transactionDate = DateTime(date.year, date.month, date.day);

    if (transactionDate == today) {
      final hour = date.hour;
      final minute = date.minute.toString().padLeft(2, '0');
      final period = hour < 12 ? 'صباحاً' : 'مساءً';
      final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
      return 'اليوم، ${displayHour}:$minute $period';
    } else if (transactionDate == yesterday) {
      final hour = date.hour;
      final minute = date.minute.toString().padLeft(2, '0');
      final period = hour < 12 ? 'صباحاً' : 'مساءً';
      final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
      return 'أمس، ${displayHour}:$minute $period';
    } else {
      final months = [
        'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
        'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'
      ];
      final hour = date.hour;
      final minute = date.minute.toString().padLeft(2, '0');
      final period = hour < 12 ? 'صباحاً' : 'مساءً';
      final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
      return '${date.day} ${months[date.month - 1]}، ${displayHour}:$minute $period';
    }
  }

  IconData _getTransactionIcon(String type) {
    final lowerType = type.toLowerCase();
    if (lowerType.contains('top-up') || lowerType.contains('شحن') || lowerType.contains('recharge')) {
      return Icons.add_rounded;
    } else if (lowerType.contains('reward') || lowerType.contains('مكافأة') || lowerType.contains('task')) {
      return Icons.star_rounded;
    } else if (lowerType.contains('purchase') || lowerType.contains('شراء') || lowerType.contains('equipment')) {
      return Icons.shopping_bag_rounded;
    } else if (lowerType.contains('level') || lowerType.contains('تعزيز') || lowerType.contains('boost')) {
      return Icons.local_fire_department_rounded;
    } else if (lowerType.contains('transfer') || lowerType.contains('تحويل') || lowerType.contains('bank')) {
      return Icons.add_rounded;
    }
    return Icons.receipt_rounded;
  }

  Color _getTransactionColor(String type, double amount) {
    final lowerType = type.toLowerCase();
    if (amount > 0) {
      // Positive transactions
      if (lowerType.contains('point') || lowerType.contains('نقطة') || 
          lowerType.contains('pts') || lowerType.contains('reward') || 
          lowerType.contains('مكافأة') || lowerType.contains('task')) {
        return ColorManager.primaryLight; // Yellow/Gold for points
      }
      return ColorManager.success; // Green for balance
    } else {
      // Negative transactions
      if (lowerType.contains('point') || lowerType.contains('نقطة') || 
          lowerType.contains('pts') || lowerType.contains('level') || 
          lowerType.contains('تعزيز') || lowerType.contains('boost')) {
        return ColorManager.warning; // Orange for points deduction
      }
      return ColorManager.error; // Red for balance deduction
    }
  }

  String _formatAmount(String type, double amount) {
    final isPositive = amount > 0;
    final sign = isPositive ? '+' : '-';
    final absAmount = amount.abs();
    
    if (type.toLowerCase().contains('point') || type.toLowerCase().contains('نقطة') || 
        type.toLowerCase().contains('pts')) {
      return 'PTS ${absAmount.toInt()} $sign';
    }
    return 'SAR ${absAmount.toStringAsFixed(0)} $sign';
  }

  @override
  Widget build(BuildContext context) {
    final isPositive = transaction.amount > 0;
    final color = _getTransactionColor(transaction.type, transaction.amount);
    final icon = _getTransactionIcon(transaction.type);

    return Container(
      margin: EdgeInsets.only(bottom: AppHeight.s12),
      padding: EdgeInsets.all(AppWidth.s16),
      decoration: BoxDecoration(
        color: ColorManager.secondaryDark, // Dark brown card matching the design
        borderRadius: BorderRadius.circular(AppRadius.s16),
        boxShadow: [
          BoxShadow(
            color: ColorManager.shadowDark,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Amount on Left
          Text(
            _formatAmount(transaction.type, transaction.amount),
            style: getBoldStyle(
              fontSize: FontSize.s14,
              color: color,
            ),
          ),
          
          SizedBox(width: AppWidth.s12),
          
          // Transaction Info in Middle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  transaction.item,
                  style: getBoldStyle(
                    fontSize: FontSize.s14,
                    color: ColorManager.white,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                ),
                SizedBox(height: AppHeight.s4),
                Text(
                  _formatDate(transaction.date),
                  style: getRegularStyle(
                    fontSize: FontSize.s12,
                    color: ColorManager.white.withValues(alpha: 0.7),
                  ),
                  textAlign: TextAlign.right,
                ),
              ],
            ),
          ),
          
          SizedBox(width: AppWidth.s12),
          
          // Icon on Right
          Container(
            width: AppWidth.s40,
            height: AppHeight.s40,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(AppRadius.s8),
            ),
            child: Icon(
              icon,
              color: color,
              size: AppSize.s20,
            ),
          ),
        ],
      ),
    );
  }
}

