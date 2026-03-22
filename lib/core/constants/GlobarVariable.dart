import 'package:flutter/cupertino.dart';

createTextMain(String name, Color color, int fontsize, var fontweight) {
  return Text(
    name,
    style: TextStyle(
      color: color,
      fontSize: 16,
      fontWeight: fontweight,
    ),
  );
}
