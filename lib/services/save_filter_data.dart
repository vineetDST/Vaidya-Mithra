


import 'package:flutter/material.dart';

class Filter with ChangeNotifier {
  final String? category;
  final String? subcategory;
  bool isIPchecked;

  Filter({
     this.category,
     this.subcategory,
    this.isIPchecked = false,
  });
}