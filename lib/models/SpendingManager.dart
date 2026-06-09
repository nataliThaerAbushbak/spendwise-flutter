import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spending_app/models/spending.dart';

class SpendingManager {
  static final SpendingManager instance = SpendingManager._();
  SpendingManager._();

  static late final SharedPreferences _prefs;

  final List<Spending> listspeding = [];

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    List<String> save_data = _prefs.getStringList('my_spending') ?? [];

    for (var element in save_data) {
      Map<String, dynamic> map = jsonDecode(element);

      instance.listspeding.add(Spending.fromMap(map));
    }
  }

  addSpending(Spending spending) async {
    listspeding.add(spending);

    List<String> stringlist = listspeding
        .map((e) => jsonEncode(e.toMap()))
        .toList();
    await _prefs.setStringList('my_spending', stringlist);
  }

  removeSpending(Spending spending) async {
    listspeding.remove(spending);

    List<String> stringlist = listspeding
        .map((e) => jsonEncode(e.toMap()))
        .toList();
    await _prefs.setStringList('my_spending', stringlist);
  }
}