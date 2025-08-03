import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sushi_go_round/components/dish.dart';
import 'package:sushi_go_round/components/sushi.dart';

class AddSushiButton extends ConsumerWidget {
  const AddSushiButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      onPressed: () {
        ref
            .read(dishNotifierProvider.notifier)
            .addSushi(Sushi(name: "maguro", cost: 120));
      },
      icon: Icon(Icons.add_box_outlined),
    );
  }
}
