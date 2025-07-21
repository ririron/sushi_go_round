import 'package:flutter_dotenv/flutter_dotenv.dart';

class Sushi {
  String? name;
  int? cost;
  String? imagePath;

  Sushi({this.name, this.cost})
    : imagePath = name != null ? '${dotenv.env['BASEURL']}/$name.png' : null;

  Map<String, dynamic> toJson() {
    return {"name": name, "cost": cost, "imagePath": imagePath};
  }
}

class SushiController {
  List<Sushi>? sushiList;
  double pxPerSec = 8.0;
  int showNum = 6;

  void addSushi(Sushi newSuShi) {
    sushiList?.add(newSuShi);
  }

  void removeTopSushi() {
    sushiList?.removeAt(0);
  }

  List<Map<String, dynamic>>? getSushiJson() {
    return sushiList?.map((sushi) => sushi.toJson()).toList();
  }
}
