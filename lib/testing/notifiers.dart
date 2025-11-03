

import 'package:flutter/material.dart';
import 'package:ysr_mithra/testing/data.dart';

class MultipleNotifier extends ChangeNotifier {
  List<String> _selecteItems;
  MultipleNotifier(this._selecteItems);
  List<String> get selectedItems => _selecteItems;

  bool isHaveItem(String value) => _selecteItems.contains(value);

  addItem(String value) {
    if (!isHaveItem(value)) {
      _selecteItems.add(value);
      notifyListeners();
    }
  }

  removeItem(String value) {
    if (isHaveItem(value)) {
      _selecteItems.remove(value);
      notifyListeners();
    }
  }
}



class MultipleNotifierForTreatment extends ChangeNotifier {
  List<String> _selecteItems;
  MultipleNotifierForTreatment(this._selecteItems);
  List<String> get selectedItems => _selecteItems;

  bool isHaveItem(String value) => _selecteItems.contains(value);

  addItem(String value) {
    if (!isHaveItem(value)) {
      _selecteItems.add(value);
      notifyListeners();
    }
  }

  removeItem(String value) {
    if (isHaveItem(value)) {
      _selecteItems.remove(value);
      notifyListeners();
    }
  }
}






class DrawerSelectedRole extends ChangeNotifier {
  String _selectedRole;


  DrawerSelectedRole(this._selectedRole);


  String get selectedrole => _selectedRole;

  bool isHaveItem(String value) => _selectedRole.contains(value);

  addRole(String value) {

    /* if (!isHaveItem(value)) {
      _selectedcategory == value;
      notifyListeners();
    }*/


    _selectedRole = value;
    notifyListeners();
  }


}








class MultipleNotifierForFiltering extends ChangeNotifier {
  String _selectedcategory;


   MultipleNotifierForFiltering(this._selectedcategory);


  String get selectedcategory => _selectedcategory;

  bool isHaveItem(String value) => _selectedcategory.contains(value);

  addcategory(String value) {

   /* if (!isHaveItem(value)) {
      _selectedcategory == value;
      notifyListeners();
    }*/


    _selectedcategory = value;
    notifyListeners();
  }


}
