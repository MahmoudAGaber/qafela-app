import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

// Drop Visual Configuration
class DropVisual {
  final String shape;
  final String primaryColor;
  final String secondaryColor;
  final String symbol;
  final String animation;

  DropVisual({
    required this.shape,
    required this.primaryColor,
    required this.secondaryColor,
    required this.symbol,
    required this.animation,
  });
}

final Map<String, DropVisual> dropVisualMap = {
  "i1": DropVisual(shape: 'rectangle', primaryColor: '#FFD700', secondaryColor: '#FFE066', symbol: '🎁', animation: 'glow'),
  "i2": DropVisual(shape: 'rectangle', primaryColor: '#800080', secondaryColor: '#D8BFD8', symbol: '⚔️', animation: 'shake'),
  "i3": DropVisual(shape: 'circle', primaryColor: '#C0C0C0', secondaryColor: '#FFFFFF', symbol: '💍', animation: 'rotate'),
  "i4": DropVisual(shape: 'rectangle', primaryColor: '#87CEFA', secondaryColor: '#B0E0E6', symbol: '🧪', animation: 'bounce'),
  "i5": DropVisual(shape: 'multiFacet', primaryColor: '#1E90FF', secondaryColor: '#ADD8E6', symbol: '💎', animation: 'glow'),
  "i6": DropVisual(shape: 'rectangle', primaryColor: '#FFA500', secondaryColor: '#FFD580', symbol: '💳', animation: 'shake'),
};

class DropScreenView extends StatefulWidget {
  const DropScreenView({super.key});

  @override
  State<DropScreenView> createState() => _DropScreenViewState();
}

class _DropScreenViewState extends State<DropScreenView> with TickerProviderStateMixin {
  late DateTime targetTime;
  late Timer _timer;
  Duration remaining = Duration.zero;
  final List<Map<String, dynamic>> purchaseHistory = [];
  int _lastPointsGain = 0;
  int currentPoints = 2500;

  late AnimationController _glowController;
  late AnimationController _rotateController;
  late AnimationController _shakeController;
  late AnimationController _bounceController;

  final List<Map<String, dynamic>> items = [
    {"id": "i1", "name": "صندوق ذهبي", "price": 120.0, "points": 50, "barter": false, "stock": 5, "maxStock": 5, "rarity": "rare", "description": "صندوق يحتوي على مكافآت"},
    {"id": "i2", "name": "سيف نادر", "price": 200.0, "points": 100, "barter": false, "stock": 2, "maxStock": 2, "rarity": "legendary", "description": "سيف ذو قوة عالية"},
    {"id": "i3", "name": "خاتم أثري", "price": 80.0, "points": 0, "barter": true, "stock": 3, "maxStock": 3, "rarity": "legendary", "description": "عنصر نادر للمقايضة"},
    {"id": "i4", "name": "جرعة سحرية", "price": 50.0, "points": 20, "barter": false, "stock": 10, "maxStock": 10, "rarity": "common", "description": "تعزيز سريع للنقاط"},
    {"id": "i5", "name": "جوهرة زرقاء", "price": 150.0, "points": 70, "barter": false, "stock": 4, "maxStock": 4, "rarity": "rare", "description": "جوهرة ثمينة"},
    {"id": "i6", "name": "بطاقة نادرة", "price": 60.0, "points": 0, "barter": true, "stock": 6, "maxStock": 6, "rarity": "rare", "description": "بطاقة خاصة للمقايضة"},
  ];

  @override
  void initState() {
    super.initState();
    targetTime = DateTime.now().add(const Duration(hours: 1, minutes: 30));
    remaining = targetTime.difference(DateTime.now());
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final diff = targetTime.difference(DateTime.now());
      setState(() {
        remaining = diff.isNegative ? Duration.zero : diff;
      });
    });

    _glowController = AnimationController(vsync: this, duration: const Duration(seconds: 1))..repeat(reverse: true);
    _rotateController = AnimationController(vsync: this, duration: const Duration(seconds: 3))..repeat();
    _shakeController = AnimationController(vsync: this, duration: const Duration(milliseconds: 500))..repeat(reverse: true);
    _bounceController = AnimationController(vsync: this, duration: const Duration(milliseconds: 800))..repeat(reverse: true);
  }

  @override
  void dispose() {
    _timer.cancel();
    _glowController.dispose();
    _rotateController.dispose();
    _shakeController.dispose();
    _bounceController.dispose();
    super.dispose();
  }

  bool isBarter(Map<String, dynamic> item) => (item["barter"] as bool?) ?? false;

  void _showMsg(String txt) => ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(txt),
      backgroundColor: ColorManager.primary,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.s12),
      ),
    ),
  );

  Future<void> handlePurchaseConfirm(int index) async {
    int currentPoints = 2500;
    final item = items[index];
    final price = (item["price"] as num).toDouble();
    final stock = (item["stock"] as num?)?.toInt() ?? 0;
    final pointsGain = (item["points"] as num?)?.toInt() ?? 0;

    if (remaining.inSeconds <= 0 || stock <= 0 || currentPoints < price) {
      _showMsg(stock <= 0 ? "العنصر غير متوفر" : "رصيدك غير كافٍ أو انتهت القافلة");
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.s20),
        ),
        title: Text(
          "تأكيد شراء ${item["name"]}",
          style: getBoldStyle(fontSize: FontSize.s18),
        ),
        content: Text(
          isBarter(item) ? "قابل للمقايضة" : "تكسب +$pointsGain نقطة",
          style: getRegularStyle(fontSize: FontSize.s14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(
              "إلغاء",
              style: getMediumStyle(fontSize: FontSize.s14),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorManager.primary,
              foregroundColor: ColorManager.white,
            ),
            child: const Text("تأكيد"),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      setState(() {
        items[index]["stock"] = stock - 1;
        if (!isBarter(item) && pointsGain > 0) {
          _lastPointsGain = pointsGain;
        }
        purchaseHistory.insert(0, {
          "time": DateTime.now(),
          "name": item["name"],
          "price": price,
          "points": isBarter(item) ? 0 : pointsGain,
        });
      });
      _showMsg("${item["name"]} تم الشراء بنجاح ✅");
    }
  }

  Color rarityColor(String? r) {
    switch (r) {
      case "common": return ColorManager.grey;
      case "rare": return ColorManager.warning;
      case "legendary": return const Color(0xFF9C27B0);
      default: return ColorManager.primary;
    }
  }

  Widget animatedSymbol(DropVisual visual) {
    switch (visual.animation) {
      case 'glow':
        return FadeTransition(
          opacity: _glowController.drive(Tween(begin: 0.5, end: 1.0)),
          child: Text(visual.symbol, style: const TextStyle(fontSize: 36)),
        );
      case 'rotate':
        return RotationTransition(
          turns: _rotateController,
          child: Text(visual.symbol, style: const TextStyle(fontSize: 36)),
        );
      case 'shake':
        return AnimatedBuilder(
          animation: _shakeController,
          builder: (context, child) {
            double offset = sin(_shakeController.value * pi * 4) * 4;
            return Transform.translate(offset: Offset(offset, 0), child: child);
          },
          child: Text(visual.symbol, style: const TextStyle(fontSize: 36)),
        );
      case 'bounce':
        return SlideTransition(
          position: _bounceController.drive(Tween(begin: const Offset(0,0.1), end: const Offset(0,-0.1))),
          child: Text(visual.symbol, style: const TextStyle(fontSize: 36)),
        );
      default:
        return Text(visual.symbol, style: const TextStyle(fontSize: 36));
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool active = remaining.inSeconds > 0;

    return Scaffold(
      backgroundColor: ColorManager.scaffoldBackground,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
        title: Text(
          "⚡ قافلة",
          style: getBoldStyle(
            fontSize: FontSize.s20,
            color: ColorManager.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: ColorManager.primary,
        foregroundColor: ColorManager.white,
        elevation: 0,
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // Header Stats
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(AppWidth.s16),
              child: _buildHeaderStats(),
            ),
          ),

          // Purchase History
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: AppWidth.s16),
              child: Row(
                children: [
                  Text(
                    "🛒 سجل المشتريات",
                    style: getBoldStyle(
                      fontSize: FontSize.s18,
                      color: ColorManager.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          purchaseHistory.isEmpty
              ? SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(AppWidth.s16),
                    child: Container(
                      padding: EdgeInsets.all(AppWidth.s24),
                      decoration: BoxDecoration(
                        color: ColorManager.white,
                        borderRadius: BorderRadius.circular(AppRadius.s16),
                        border: Border.all(color: ColorManager.borderColor),
                      ),
                      child: Center(
                        child: Text(
                          "لا توجد مشتريات بعد",
                          style: getRegularStyle(
                            fontSize: FontSize.s14,
                            color: ColorManager.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  ),
                )
              : SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final purchase = purchaseHistory[index];
                      final time = purchase["time"] as DateTime;
                      return Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppWidth.s16,
                          vertical: AppHeight.s4,
                        ),
                        child: _buildPurchaseHistoryCard(purchase, time),
                      );
                    },
                    childCount: purchaseHistory.length,
                  ),
                ),

          // Items Grid
          SliverPadding(
            padding: EdgeInsets.all(AppWidth.s16),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final item = items[index];
                  final stock = (item["stock"] as num?)?.toInt() ?? 0;
                  final maxStock = (item["maxStock"] as num?)?.toInt() ?? 0;
                  final visual = dropVisualMap[item["id"]]!;
                  int currentPoints = 2500;
                  final price = (item["price"] as num).toDouble();
                  final pointsGain = (item["points"] as num?)?.toInt() ?? 0;
                  final barter = isBarter(item);
                  final canBuy = active && stock > 0 && currentPoints >= price;

                  return _buildItemCard(item, visual, stock, maxStock, price, pointsGain, barter, canBuy);
                },
                childCount: items.length,
              ),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: AppHeight.s12,
                crossAxisSpacing: AppWidth.s12,
                childAspectRatio: 0.7,
              ),
            ),
          ),
          
          SliverToBoxAdapter(
            child: SizedBox(height: AppHeight.s32),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderStats() {
    return Container(
      padding: EdgeInsets.all(AppWidth.s16),
      decoration: BoxDecoration(
        color: ColorManager.white,
        borderRadius: BorderRadius.circular(AppRadius.s20),
        boxShadow: [
          BoxShadow(
            color: ColorManager.shadowColor,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Balance
          Expanded(
            child: _buildStatCard(
              "رصيدك",
              "${currentPoints.toStringAsFixed(2)} د.ع",
              Icons.account_balance_wallet_rounded,
              ColorManager.success,
            ),
          ),
          SizedBox(width: AppWidth.s12),
          // Points
          Expanded(
            child: _buildStatCard(
              "نقاطك",
              "${currentPoints.toStringAsFixed(0)}${_lastPointsGain > 0 ? ' (+$_lastPointsGain)' : ''}",
              Icons.star_rounded,
              ColorManager.warning,
            ),
          ),
          SizedBox(width: AppWidth.s12),
          // Timer
          _buildTimerCircle(),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.all(AppWidth.s12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.s12),
        border: Border.all(
          color: color.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: AppSize.s18),
              SizedBox(width: AppWidth.s4),
              Text(
                title,
                style: getMediumStyle(
                  fontSize: FontSize.s12,
                  color: ColorManager.textSecondary,
                ),
              ),
            ],
          ),
          SizedBox(height: AppHeight.s6),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            child: Text(
              value,
              key: ValueKey(value),
              style: getBoldStyle(
                fontSize: FontSize.s16,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimerCircle() {
    final progress = remaining.inSeconds / (1.5 * 3600);
    final isLowTime = remaining.inSeconds < 300;
    
    return SizedBox(
      width: AppWidth.s80,
      height: AppHeight.s80,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: AppWidth.s80,
            height: AppHeight.s80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: ColorManager.goldGradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: ColorManager.primary.withValues(alpha: 0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
          ),
          SizedBox(
            width: AppWidth.s70,
            height: AppHeight.s70,
            child: CircularProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              strokeWidth: 6,
              backgroundColor: ColorManager.white.withValues(alpha: 0.3),
              valueColor: AlwaysStoppedAnimation<Color>(
                isLowTime ? ColorManager.error : ColorManager.warning,
              ),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.timer_rounded,
                size: AppSize.s20,
                color: ColorManager.white,
              ),
              SizedBox(height: AppHeight.s2),
              Text(
                "${remaining.inHours.toString().padLeft(2, '0')}:${remaining.inMinutes.remainder(60).toString().padLeft(2, '0')}:${remaining.inSeconds.remainder(60).toString().padLeft(2, '0')}",
                style: getBoldStyle(
                  fontSize: FontSize.s11,
                  color: ColorManager.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPurchaseHistoryCard(Map<String, dynamic> purchase, DateTime time) {
    return Container(
      margin: EdgeInsets.only(bottom: AppHeight.s8),
      decoration: BoxDecoration(
        color: ColorManager.white,
        borderRadius: BorderRadius.circular(AppRadius.s12),
        boxShadow: [
          BoxShadow(
            color: ColorManager.shadowColor,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: ColorManager.borderColor,
          width: 1,
        ),
      ),
      child: ListTile(
        leading: Container(
          padding: EdgeInsets.all(AppWidth.s8),
          decoration: BoxDecoration(
            color: ColorManager.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(AppRadius.s8),
          ),
          child: Icon(
            Icons.shopping_bag_rounded,
            color: ColorManager.primary,
            size: AppSize.s20,
          ),
        ),
        title: Text(
          purchase["name"],
          style: getBoldStyle(
            fontSize: FontSize.s14,
            color: ColorManager.textPrimary,
          ),
        ),
        subtitle: Text(
          purchase["points"] > 0
              ? "السعر: ${purchase["price"].toStringAsFixed(0)} د.ع | نقاط: ${purchase["points"]}"
              : "السعر: ${purchase["price"].toStringAsFixed(0)} د.ع | قابل للمقايضة",
          style: getRegularStyle(
            fontSize: FontSize.s12,
            color: ColorManager.textSecondary,
          ),
        ),
        trailing: Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppWidth.s8,
            vertical: AppHeight.s4,
          ),
          decoration: BoxDecoration(
            color: ColorManager.backgroundLight,
            borderRadius: BorderRadius.circular(AppRadius.s8),
          ),
          child: Text(
            "${time.hour.toString().padLeft(2,'0')}:${time.minute.toString().padLeft(2,'0')}:${time.second.toString().padLeft(2,'0')}",
            style: getRegularStyle(
              fontSize: FontSize.s11,
              color: ColorManager.textSecondary,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildItemCard(
    Map<String, dynamic> item,
    DropVisual visual,
    int stock,
    int maxStock,
    double price,
    int pointsGain,
    bool barter,
    bool canBuy,
  ) {
    final rarity = item["rarity"] as String?;
    final isRare = rarity == "rare" || rarity == "legendary";

    return Container(
      decoration: BoxDecoration(
        color: ColorManager.white,
        borderRadius: BorderRadius.circular(AppRadius.s16),
        border: Border.all(
          color: isRare
              ? rarityColor(rarity)
              : ColorManager.borderColor,
          width: isRare ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: isRare
                ? rarityColor(rarity).withValues(alpha: 0.2)
                : ColorManager.shadowColor,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(AppWidth.s12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon
            Center(
              child: Container(
                padding: EdgeInsets.all(AppWidth.s12),
                decoration: BoxDecoration(
                  color: ColorManager.backgroundLight,
                  borderRadius: BorderRadius.circular(AppRadius.s12),
                ),
                child: animatedSymbol(visual),
              ),
            ),
            SizedBox(height: AppHeight.s8),
            
            // Name
            Text(
              item["name"],
              textAlign: TextAlign.center,
              style: getBoldStyle(
                fontSize: FontSize.s14,
                color: ColorManager.textPrimary,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            
            // Description
            if (item["description"] != null) ...[
              SizedBox(height: AppHeight.s4),
              Text(
                item["description"] ?? "",
                textAlign: TextAlign.center,
                style: getRegularStyle(
                  fontSize: FontSize.s11,
                  color: ColorManager.textSecondary,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            
            SizedBox(height: AppHeight.s8),
            
            // Price/Points
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppWidth.s8,
                vertical: AppHeight.s4,
              ),
              decoration: BoxDecoration(
                color: barter
                    ? ColorManager.warning.withValues(alpha: 0.1)
                    : ColorManager.success.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppRadius.s8),
              ),
              child: Text(
                barter
                    ? "قابل للمقايضة"
                    : "السعر: ${price.toStringAsFixed(0)} د.ع  +$pointsGain نقطة",
                style: getBoldStyle(
                  fontSize: FontSize.s12,
                  color: barter ? ColorManager.warning : ColorManager.success,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            
            const Spacer(),
            
            // Stock Progress
            Column(
              children: [
                LinearProgressIndicator(
                  value: maxStock > 0 ? stock / maxStock : 0,
                  color: rarityColor(rarity),
                  backgroundColor: ColorManager.lightGrey,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(AppRadius.s3),
                ),
                SizedBox(height: AppHeight.s4),
                Text(
                  "المخزون: $stock / $maxStock",
                  style: getRegularStyle(
                    fontSize: FontSize.s11,
                    color: ColorManager.textSecondary,
                  ),
                ),
              ],
            ),
            
            SizedBox(height: AppHeight.s8),
            
            // Buy Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: canBuy ? () => handlePurchaseConfirm(items.indexOf(item)) : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: canBuy ? ColorManager.primary : ColorManager.grey,
                  foregroundColor: ColorManager.white,
                  padding: EdgeInsets.symmetric(vertical: AppHeight.s10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.s10),
                  ),
                ),
                child: Text(
                  canBuy
                      ? "شراء"
                      : stock <= 0
                          ? "غير متوفر"
                          : "رصيد غير كافٍ",
                  style: getBoldStyle(
                    fontSize: FontSize.s13,
                    color: ColorManager.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
