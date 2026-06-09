import 'dart:developer';
import 'package:flutter/foundation.dart' hide Category;
import 'package:flutter/material.dart';
import 'package:flutter/material.dart' as Home;
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:spending_app/models/spending.dart';
import 'Home.dart';

class NewSpending extends StatefulWidget {
  Function(Spending spending) add_spending;
   NewSpending({
    Key? key,
    required this.add_spending}): super(key:key);

  @override
  State<NewSpending> createState() => _NewspendingState();
}

class _NewspendingState extends State<NewSpending> {
  //controller is a value holder for the textfield
  final titleController =TextEditingController();
  final amountController =TextEditingController();

  final DateTime initialDate = DateTime.now();
  late final DateTime firstDate = DateTime(initialDate.year-1);

  DateTime? selectedDate;

  final format= DateFormat().add_yMd();
  Category? selectedCategory;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(30),
      color: Home.Theme.of(context).colorScheme.primaryContainer,
      height: 500,
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            decoration: InputDecoration(
              label: Text("Title",style: Theme.of(context).textTheme.titleLarge,),
            ),
            controller:titleController,
          ),
          SizedBox(height:30),
          TextField(

            //onChanged:(value){
            //  log(value);
           // },
            decoration: InputDecoration(
              label: Text("Amount",style: Theme.of(context).textTheme.titleLarge,),
            ),
            controller:amountController,
            //keyboard type takes an obj of text type
            keyboardType:TextInputType.number,
          ),
          SizedBox(height:10),
          Row(
            children: [
              DropdownButton(
                 style: TextStyle(color:Home.Theme.of(context).colorScheme.onPrimaryContainer,fontSize:16 ),
                 hint:Text("Category"),
                 value:selectedCategory,
                  items:
                  Category.values.map((e)=>DropdownMenuItem(child:Text(e.name),value:e!)).toList(),
                  onChanged:(value){
                   if(value!=null){
                     setState(() {
                       selectedCategory= value;
                     });
                     log(value.toString());
                     }}),
              SizedBox(width:60),
              Text(
                  selectedDate== null? "no selected date": format.format(selectedDate!),style: TextStyle(color:Home.Theme.of(context).colorScheme.onPrimaryContainer,fontSize:16),
              ),
              IconButton(
                onPressed:() async{
                  //pickeddate does'nt appear out of the onpressed function
                  DateTime? pickedDate= await showDatePicker(context: context,

                    firstDate:firstDate,
                    initialDate:initialDate ,
                    lastDate: DateTime.now(),);
                  setState(() {
                    selectedDate=pickedDate;
                    log(selectedDate.toString());
                  });
                },
                //obj icon not icons
                icon:Icon(Icons.calendar_month_outlined),

              ),


            ],
          ),
          SizedBox(height:20),
          Row(
            mainAxisAlignment:MainAxisAlignment.center,
            children: [

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:Home.Theme.of(context).colorScheme.onPrimaryContainer,
                  foregroundColor: Colors.white,
                ),
                  onPressed: (){
                double amount_num=double.parse(amountController.text);
                  String titleAstext=titleController.text;
                bool _inValidAmount = amount_num==null|| amount_num<0;
                bool _invalidTitle= titleAstext.trim().isEmpty;
                if(!_invalidTitle&&!_inValidAmount&& selectedDate!=null&&selectedCategory!=null){
                widget.add_spending(Spending(
                    title:titleAstext,
                    amount: amount_num,
                    category: selectedCategory!,
                    date: selectedDate!));
                }else{
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor:Colors.red,
                        content: Text("something went wrong"),));
                }
                },
                  child: Text("save")),
              SizedBox(width:20),
              //outline has the pop function
              OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor:Home.Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                  onPressed: (){
                    Navigator.pop(context);}
                  , child: Text('Cancel'))
            ],
          )
        ],
      ),
    );  }
}
