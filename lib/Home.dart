import 'package:flutter/material.dart';
import 'package:spending_app/models/spending.dart';
import 'models/SpendingManager.dart';
import 'widgets/item_spending.dart';
import 'widgets/chart.dart';

class Home extends StatefulWidget {
  Function(Spending spending)?  remove_spending;
    Home({
    super.key,
    required this.spendings,
     this.remove_spending,
    });
 List<Spending> spendings;

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    var widthscreen = MediaQuery.of(context).size.width;

    return widthscreen > 600
        ? Row(
      children: [
        Expanded(child: Chart()),

        Expanded(
          child: ListView.builder(
            itemCount: SpendingManager.instance.listspeding.length,
            itemBuilder: (ctx, index) {
              final spending = SpendingManager.instance.listspeding[index];
              return item_spending(
                spending: spending,
                onDelete: () {
                  setState(() {
                    SpendingManager.instance.removeSpending(spending);
                  });
                },
              );

            },
          ),
        ),
      ],
    )
        : Column(
      children: [
        Expanded(child: Chart()),
        Expanded(
          flex: 2,
          child: ListView.builder(
            itemCount: SpendingManager.instance.listspeding.length,
            itemBuilder: (ctx, index) {
              final spending = SpendingManager.instance.listspeding[index];
              return item_spending(
             spending: spending,
             onDelete: () {
               setState(() {
                 SpendingManager.instance.removeSpending(spending);
               });
             }
              );
            },
          ),
        ),
      ],
    );

  }
}
