import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class StatusBarController extends GetxController {
  // warna default status bar
  final Rx<Color> currentColor = const Color(0xFF123C88).obs;

  @override
  void onInit() {
    super.onInit();
    _applyStatusBar(currentColor.value);
  }

  void changeStatusBar(Color color, {Brightness brightness = Brightness.light}) {
    currentColor.value = color;
    _applyStatusBar(color, brightness: brightness);
  }

  void _applyStatusBar(Color color, {Brightness brightness = Brightness.light}) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: color,
      statusBarIconBrightness: brightness,
    ));
  }

  @override
  void onClose() {
    // kembalikan ke default bila controller dihapus
    _applyStatusBar(const Color(0xFF123C88));
    super.onClose();
  }
}
