import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'lane.g.dart';

class LaneConfig {
  final double speed; // px / sec
  final double visibleRatio;

  const LaneConfig({required this.speed, required this.visibleRatio});

  LaneConfig copyWith({double? speed, double? visibleRatio}) {
    return LaneConfig(
      speed: speed ?? this.speed,
      visibleRatio: visibleRatio ?? this.visibleRatio,
    );
  }
}

@riverpod
class LaneController extends _$LaneController {
  @override
  LaneConfig build() {
    return LaneConfig(speed: 0.8, visibleRatio: 0.6);
  }

  void changeSpeed(double newSpeed) {
    state = state.copyWith(speed: newSpeed);
  }

  void changeVisibleRatio(double newRatio) {
    state = state.copyWith(visibleRatio: newRatio);
  }
}

/// DishControllerが持つdistListを参照して、
/// アニメーションを使い、Dishを右から左へ流していくウィジェット
class Belt extends ConsumerStatefulWidget {
  const Belt({super.key, double speed = 0.8});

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
      duration: const Duration(seconds: 10),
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
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              // TODO: Add dishes from DishController here
              // Each dish should be positioned based on _controller.value
            ],
          ),
        );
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
          Container(color: color),
          // 上に重ねるレーン（visibleRatioで表示制限）
          Align(
            alignment: Alignment.centerRight,
            child: ClipRect(
              child: Container(
                width:
                    MediaQuery.of(context).size.width * laneCtrl.visibleRatio,
                color: color.withValues(alpha: 0.3),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
