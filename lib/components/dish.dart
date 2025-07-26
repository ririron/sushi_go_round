import 'package:flutter/widgets.dart';
import 'package:sushi_go_round/components/sushi.dart';
import 'package:sushi_go_round/main.dart';

class Dish extends StatelessWidget {
  final Sushi sushi;
  final double _width = 100;
  final double _height = 100;

  const Dish({super.key, required this.sushi});

  @override
  Widget build(BuildContext context) {
    logger.d(sushi.imagePath);
    return Image.asset(sushi.imagePath ?? '', width: _width, height: _height);
  }
}

class DishController {
  final List<Dish> dishList;

  const DishController({required this.dishList});

  void addSushi(Sushi newSuShi) {
    dishList.add(Dish(sushi: newSuShi));
  }

  void removeTopSushi() {
    dishList.removeAt(0);
  }

  int? enableIdx(int idx) {
    return (idx < 0) || (idx >= dishList.length) ? idx : null;
  }

  Dish? getDish(int idx) {
    return enableIdx(idx) != null ? dishList[idx] : null;
  }

  List<Map<String, dynamic>>? getSushiJson() {
    return dishList.map((dish) => dish.sushi.toJson()).toList();
  }
}
