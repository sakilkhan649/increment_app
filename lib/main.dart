import 'package:flutter/material.dart';
void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
//Increment Method
  int value=0;
  Increment(){
    setState(() {
      value++;
    });
  }
  //Decrement Method
  Decrement(){
    setState(() {
      if(value>0){
        value--;
      }
      if(value==0){
        //SnackBar Method Call
        MyscacBar("This is zero", context);
      }
    });
  }
 //SnackBar Method
  MyscacBar(messege,context){
    return ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content:Text(messege)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(value.toString(),style: TextStyle(fontSize: 50),),
              SizedBox(height: 10),
              FloatingActionButton(
                tooltip: "Increment",
                backgroundColor: Colors.cyan,
                child: Icon(Icons.add),
                  onPressed: (){Increment();}),
              SizedBox(height: 20),
              FloatingActionButton(
                  tooltip: "Decrement",
                  backgroundColor: Colors.cyan,
                child: Icon(Icons.remove),
                  onPressed: (){Decrement();}),
            ],
        ),
      ),
    );
  }
}
