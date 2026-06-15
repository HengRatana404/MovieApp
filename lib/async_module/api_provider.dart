import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'api_app.dart';
import 'dark_logic.dart';
import 'gridstyle_logic.dart';

Widget apiProvider() {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => DarkLogic()),
      ChangeNotifierProvider(create: (context) => GridStyleLogic()),
    ],
    child: ApiApp(),
  );
}
