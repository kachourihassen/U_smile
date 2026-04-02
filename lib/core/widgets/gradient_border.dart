import 'package:flutter/material.dart';

final kInnerDecoration = BoxDecoration(
  color: Colors.transparent,
  border: Border.all(color: Colors.white),
  borderRadius: BorderRadius.circular(32),
);

final kGradientBoxDecoration = BoxDecoration(
  gradient: LinearGradient(colors: [Colors.black, Colors.redAccent]),
  border: Border.all(
    color: Colors.transparent,
  ),
  borderRadius: BorderRadius.circular(32),
);
