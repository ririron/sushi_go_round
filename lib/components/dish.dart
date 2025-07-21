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
