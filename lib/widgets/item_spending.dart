import 'package:flutter/material.dart';
import '../models/SpendingManager.dart';
import '../models/spending.dart';

class item_spending extends StatefulWidget {
  final Spending spending;
  final VoidCallback onDelete;
  const item_spending({
    required this.spending,
    required this.onDelete,
    super.key,
  });


  @override
  State<item_spending> createState() => _item_spendingState();
}

class _item_spendingState extends State<item_spending> {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [

            // Amount with theme-based border
            Container(
              decoration: BoxDecoration(
                border: Border.all(
                  width: 2,
                  color: Theme.of(context).colorScheme.primary,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Text(
                "\$${widget.spending.amount.toStringAsFixed(2)}",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.spending.title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Text(
                  widget.spending.dateFormated,
                  style: TextStyle(color: Theme.of(context).colorScheme.secondary),
                ),
              ],
            ),
            // Category icon
            Column(
                children: [
                  IconButton(
                  color: Theme.of(context).colorScheme.primary,
                  onPressed: widget.onDelete,
                   icon: const Icon(Icons.delete),
              ),
                Icon(
                  Spending.categoryIcon[widget.spending.category],
                  color: Theme.of(context).colorScheme.primary,
                ),

              ],
            ),

        ]),
      ));
  }
}
