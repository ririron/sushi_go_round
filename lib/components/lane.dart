import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sushi_go_round/components/dish.dart';
import 'package:sushi_go_round/main.dart';

part 'lane.g.dart';

class LaneConfig {
  final int durationInSeconds;
  final double visibleRatio;

  const LaneConfig({
    required this.durationInSeconds,
    required this.visibleRatio,
  });

  LaneConfig copyWith({int? durationInSeconds, double? visibleRatio}) {
    return LaneConfig(
      durationInSeconds: durationInSeconds ?? this.durationInSeconds,
      visibleRatio: visibleRatio ?? this.visibleRatio,
    );
  }
}

@riverpod
class LaneController extends _$LaneController {
  @override
  LaneConfig build() {
    return LaneConfig(durationInSeconds: 10, visibleRatio: 0.6);
  }

  void changeSpeed(int newSeconds) {
    state = state.copyWith(durationInSeconds: newSeconds);
  }

  void changeVisibleRatio(double newRatio) {
    state = state.copyWith(visibleRatio: newRatio);
  }
}

/// DishControllerが持つdistListを参照して、
/// アニメーションを使い、Dishを右から左へ流していくウィジェット
class Belt extends ConsumerStatefulWidget {
  final int durationInSeconds;

  const Belt({super.key, required this.durationInSeconds});

  @override
  ConsumerState<Belt> createState() => _BeltState();
}

class _BeltState extends ConsumerState<Belt>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: widget.durationInSeconds),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dishs = ref.watch(dishProviderProvider);
    final dishCtrl = DishController(dishs: dishs);
    final screenWidth = MediaQuery.of(context).size.width;

    final double totalDishWidth = screenWidth + dishCtrl.getSumLength();
    final List<double> initialOffsets = dishCtrl.getAllOffsets(screenWidth);

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final double nowOffset = -_controller.value * totalDishWidth;
        List<Positioned> posDishes = [];
        for (int i = 0; i < dishs.length; i++) {
          final double currentDishX =
              (initialOffsets[i] + nowOffset) % totalDishWidth;
          final double adjustedX = currentDishX < 0
              ? currentDishX + totalDishWidth
              : currentDishX;
          posDishes.add(Positioned(left: adjustedX, child: dishs[i]));
        }
        return Stack(children: posDishes);
      },
    );
  }
}

/// Dishを流す部品の上にもう一枚重ねて、重なった部分のみを表示できるようにする。
/// その割合はLaneControllerのvisibleRatioを使う
class Lane extends ConsumerWidget {
  final double height;
  final Color color;

  const Lane({super.key, this.height = 80, this.color = Colors.brown});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final laneCtrl = ref.watch(laneControllerProvider);

    return SizedBox(
      height: height,
      child: Stack(
        children: [
          // ベースとなるレーン
          Belt(durationInSeconds: laneCtrl.durationInSeconds),
          // 上に重ねるレーン（visibleRatioで表示制限）
          Align(
            //: Alignment.centerRight,
            child: ClipRect(
              child: Container(width: 800, color: color.withValues(alpha: 0.3)),
            ),
          ),
        ],
      ),
    );
  }
}
