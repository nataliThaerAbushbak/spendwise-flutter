import 'package:flutter/services.dart';
import 'package:fl_chart/fl_chart.dart';
import 'NewSpending.dart';
import 'package:flutter/material.dart';
import 'Home.dart';
import 'data/Spending_list.dart';
import 'models/spending.dart';
import 'NewSpending.dart';
import 'package:spending_app/models/SpendingManager.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await SpendingManager.init();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]).then((_)=>runApp(MyApp()));

}

class MyApp extends StatelessWidget {
 MyApp({super.key});
  //we add the schema here
  final colorScheme =ColorScheme.fromSeed(seedColor:const Color.fromARGB(255, 49, 94, 179));
   final darkScheme= ColorScheme.fromSeed(seedColor:const Color.fromARGB(255, 9, 91, 133),brightness: Brightness.dark);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme:ThemeData().copyWith(
        useMaterial3: true,
        colorScheme: colorScheme,
        appBarTheme:
          AppBarTheme().copyWith(
            backgroundColor: colorScheme.onPrimaryContainer,
            foregroundColor: colorScheme.primaryContainer,
          ),
        cardTheme: CardThemeData().copyWith(
          color: colorScheme.secondaryContainer,
          margin: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: colorScheme.primaryContainer,
          ),
        ),


      ),
      home: const MyHomePage(title: 'my spending app'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  void addSpending(Spending s){
    setState(() {
      SpendingManager.instance.addSpending(s);

      // spendings.add(s);
    });

  }
  void deleteSpending(Spending s){
    setState(() {
      SpendingManager.instance.removeSpending(s);
      // spendings.remove(s);
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(

        title: Text(widget.title),
      ),

      body:SafeArea
        (child: Home(spendings: spendings,remove_spending: deleteSpending,)),
      floatingActionButton: FloatingActionButton(
        //bottom sheet is sized flex
        onPressed: () {
          showModalBottomSheet(context: context,
              builder: (context) {
                return NewSpending(add_spending: addSpending,);
              });
        },tooltip: 'Increment',
          child: const Icon(Icons.add)
      ),
    );


  }
}
