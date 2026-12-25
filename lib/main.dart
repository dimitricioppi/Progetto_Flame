import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'UI/menu_principale.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MenuPrincipale(),
  ));
}