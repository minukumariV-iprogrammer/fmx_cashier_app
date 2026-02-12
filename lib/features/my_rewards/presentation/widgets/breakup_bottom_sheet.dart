import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/helper.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../data/models/coin_breakup_model.dart'; // Needed for pi calculation
enum CoinBreakUp { referral, store, games, coins }

Future<void> showBreakUpBottomSheet(BuildContext context, {CoinBreakupModel? coinBreakupData}) => showModalBottomSheet(
  context: context,
  backgroundColor: Colors.white, // Explicitly set background for the donut hole
  builder: (BuildContext context) {
    final data = coinBreakupData ?? CoinBreakupModel(
      referral: 0,
      store: 0,
      games: 0,
      coins: 0,
    );
    final bottomPadding = MediaQuery.viewPaddingOf(context).bottom + 10;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomPadding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 16),
          Text(
            'FaydaMx Coins Breakup',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppTheme.color1C1C1B,
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    _buildCoinBreak(context, data.referral, CoinBreakUp.referral, "Referral Earning"),
                    _buildCoinBreak(context, data.store, CoinBreakUp.store, "via FaydaMX Stores"),
                    _buildCoinBreak(context, data.games, CoinBreakUp.games, "via Games"),
                    _buildCoinBreak(context, data.coins, CoinBreakUp.coins, "Extra Fayda Coin"),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 36),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),
                      SizedBox(
                        height: 150,
                        width: 150, // Give it a specific size for painting
                        child: CustomPieChart(data: data),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  },
);

Widget _buildCoinBreak(BuildContext context, num value, CoinBreakUp coinsBreakUp, String type) => Padding(
  padding: const EdgeInsets.only(left: 16),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        Helper.formatToText(value),
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppTheme.color323232),
      ),
      Row(
        children: [
          Container(
            height: 8,
            width: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: getBreakUpColor(coinsBreakUp),
            ),
          ),
          const SizedBox(width: 3),
          Text(
            type.capitalize(),
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: AppTheme.color233038),
          ),
        ],
      ),
      const SizedBox(height: 18),
    ],
  ),
);

Color getBreakUpColor(CoinBreakUp coinBreakUp) {
  switch (coinBreakUp) {
    case CoinBreakUp.referral:
      return AppTheme.colorFEDA33;
    case CoinBreakUp.store:
      return AppTheme.colorF95048;
    case CoinBreakUp.games:
      return AppTheme.color66C2E2;
    case CoinBreakUp.coins:
      return AppTheme.color47D7AC;
  }
}

class CustomPieChart extends StatelessWidget {
  final CoinBreakupModel data;

  const CustomPieChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) => CustomPaint(
      painter: _PieChartPainter(
        data: data,
        backgroundColor: Theme.of(context).bottomSheetTheme.backgroundColor ?? Colors.white,
      ),
      size: Size.infinite,
    );
}

class _PieChartPainter extends CustomPainter {
  final CoinBreakupModel data;
  final Color backgroundColor;

  _PieChartPainter({required this.data, required this.backgroundColor});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width / 2, size.height / 2);
    final rect = Rect.fromCircle(center: center, radius: radius);

    final total = data.total;
    if (total <= 0) return;

    // Start angle adjusted to match fl_chart's `startDegreeOffset: 240`
    double startAngle = (240 * math.pi / 180.0) - (math.pi / 2);

    final chartData = [
      {'value': data.referral, 'color': getBreakUpColor(CoinBreakUp.referral)},
      {'value': data.store, 'color': getBreakUpColor(CoinBreakUp.store)},
      {'value': data.games, 'color': getBreakUpColor(CoinBreakUp.games)},
      {'value': data.coins, 'color': getBreakUpColor(CoinBreakUp.coins)},
    ];

    for (var entry in chartData) {
      final num value = entry['value'] as num;
      if (value <= 0) continue;

      final sweepAngle = (value / total) * 2 * math.pi;
      final paint = Paint()
        ..color = entry['color'] as Color
        ..style = PaintingStyle.fill;

      canvas.drawArc(rect, startAngle, sweepAngle, true, paint);
      startAngle += sweepAngle;
    }

    // Draw the center circle to create the donut effect
    final holePaint = Paint()..color = backgroundColor;
    final holeRadius = radius * 0.60;
    canvas.drawCircle(center, holeRadius, holePaint);
  }

  @override
  bool shouldRepaint(covariant _PieChartPainter oldDelegate) {
    return oldDelegate.data != data || oldDelegate.backgroundColor != backgroundColor;
  }
}