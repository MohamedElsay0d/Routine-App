import 'package:flutter/material.dart';

abstract class AppRadius {
  static const double input = 12; 
  static const double button = 16;
  static const double card = 20;
  static const double sheet = 28;
  static const double full = 999;

  static final inputBorder = BorderRadius.circular(input);
  static final buttonBorder = BorderRadius.circular(button);
  static final cardBorder = BorderRadius.circular(card);
  static const sheetBorder =
      BorderRadius.vertical(top: Radius.circular(sheet));
}