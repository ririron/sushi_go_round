import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sushi_go_round/components/sushi.dart';

part 'dish.g.dart';

class Dish extends StatelessWidget {
  final Sushi sushi;
  final double _width = 100;
  final double _height = 100;

  const Dish({super.key, required this.sushi});

  double get width {
    return _width;
  }

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: sushi.name,
      child: Image.asset(sushi.imagePath ?? '', width: _width, height: _height),
    );
  }
}

@riverpod
class DishProvider extends _$DishProvider {
  @override
  List<Dish> build() {
    return [
      Dish(sushi: Sushi(name: "maguro", cost: 100)),
      Dish(sushi: Sushi(name: "maguro", cost: 120)),
      Dish(sushi: Sushi(name: "maguro", cost: 150)),
    ];
  }

  void addSushi(Sushi newSuShi) {
    state = [...state, Dish(sushi: newSuShi)];
  }

  void removeSushi(int idx) {
    List<Dish> removed = List<Dish>.from(state);
    removed.removeAt(idx);
    state = removed;
  }
}

class DishController {
  final List<Dish> dishs;
  final dishSpacing = 10.0; // 皿と皿の間隔
  const DishController({required this.dishs});

  int? enableIdx(int idx) {
    return (idx < 0) || (idx >= dishs.length) ? idx : null;
  }

  Dish? getDish(int idx) {
    return enableIdx(idx) != null ? dishs[idx] : null;
  }

  double getDishOffset(int idx) {
    double offset = 0.0;
    for (int i = 0; i < idx; i++) {
      offset += dishs[i].width + dishSpacing;
    }

    return offset;
  }

  List<double> getAllOffsets(double? margin) {
    margin = margin ?? 0.0;

    List<double> offsets = [];
    offsets.add(margin);
    for (int i = 1; i < dishs.length; i++) {
      offsets.add(offsets[i - 1] + dishs[i].width + dishSpacing);
    }

    return offsets;
  }

  double getSumLength() {
    double length = 0.0;
    for (Dish d in dishs) {
      length += d.width + dishSpacing;
    }

    return length;
  }

  List<Map<String, dynamic>>? getSushiJson() {
    return dishs.map((dish) => dish.sushi.toJson()).toList();
  }
}
