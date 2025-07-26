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
