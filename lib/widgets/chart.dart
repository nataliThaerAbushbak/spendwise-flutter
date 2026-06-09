import 'dart:developer';
import 'package:spending_app/models/SpendingManager.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart' as Home;
import '../Home.dart';
import '../data/Spending_list.dart';
import '../models/spending.dart';

class Chart extends StatelessWidget {

  double gettotalByCategory(Category cat) {
    double total = 0;
    for (var i in SpendingManager.instance.listspeding) {
      if (i.category == cat) {
        total += i.amount;
      }
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    var catfood = gettotalByCategory(Category.food);
    var catwork = gettotalByCategory(Category.work);
    var cattravle = gettotalByCategory(Category.travel);
    var catsub = gettotalByCategory(Category.subscriptions);
    var cathealth = gettotalByCategory(Category.health);

    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          padding: const EdgeInsets.all(20),
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
          color: const Color.fromARGB(255, 59, 96, 179) ,
            borderRadius: BorderRadius.circular(20),
          ),
          child: BarChart(
            BarChartData(
              gridData: const FlGridData(show: false),
              borderData: FlBorderData(show: false),
              titlesData: const FlTitlesData(show: false),
              alignment: BarChartAlignment.spaceAround,
              maxY: 400, 
              barGroups: [
                _buildBarGroup(0, catfood, context),
                _buildBarGroup(1, catwork, context),
                _buildBarGroup(2, cattravle, context),
                _buildBarGroup(3, catsub, context),
                _buildBarGroup(4, cathealth, context),
              ],
            ),
          ),
        );
      },
    );
  }

  BarChartGroupData _buildBarGroup(int x, double value, BuildContext context) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: value,
          color: Home.Theme.of(context).colorScheme.onPrimaryContainer,
          width: 20,
          borderRadius: BorderRadius.circular(10),
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            toY: 400,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}