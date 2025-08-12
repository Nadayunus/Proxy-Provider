
import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier{
  String _name='Nada';
  String get name =>_name;
  void changeName(String newName){
      _name=newName;
      notifyListeners();
  }
}
class GreetingProvider extends ChangeNotifier{
   String _greeting='Hello';
   String get greeting=>_greeting;
   void updateGreeting(UserProvider user){
    _greeting='Hello ${user._name}';
    notifyListeners();
   }
}
class ThemeProvider extends ChangeNotifier{
  bool _isDark=false;
  bool get dark=> _isDark;
  void changeTheme(){
    _isDark=!_isDark;
    notifyListeners();
  }
  ThemeMode get currentTheme=> dark? ThemeMode.dark: ThemeMode.light;
}