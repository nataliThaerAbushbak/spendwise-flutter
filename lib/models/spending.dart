import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';

enum Category {food, travel, work,subscriptions,health }
const uuid=Uuid();
class Spending {

  String id;
  String title;
  double amount;
  Category category;
  DateTime date;

  Spending({
      required this.title,
      required this.amount,
      required this.category,
      required this.date}):id=uuid.v4();

  static const categoryIcon={
  Category.travel : Icons.train_rounded,
  Category.food :Icons.set_meal_outlined,
  Category.work:Icons.work,
    Category.subscriptions:Icons.subscriptions,
    Category.health:Icons.healing,
  };
  String get dateFormated => DateFormat.yMMMd().format(this.date);
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'date': date.toIso8601String(), // تحويل التاريخ لنص
      'category': category.name, // تحويل الـ enum لنص
    };
  }

  factory Spending.fromMap(Map<String, dynamic> map) {
    final spending = Spending(
      title: map['title'],
      amount: (map['amount'] as num).toDouble(), // Safe conversion to double
      date: DateTime.parse(map['date']),
      category: Category.values.byName(map['category']),
    );
    spending.id = map['id'];
    return spending;
  }
}