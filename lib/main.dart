import 'package:flutter/material.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatefulWidget{
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String displayText = "No Text Data";

  List<String> TaskList = ["Task 01","Task02"]; 

  TextEditingController textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Scaffold(
      appBar: AppBar(
        title: Text("Todo List",style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.blue,
      ),
      body: Column(children: [
        Container(
          padding: EdgeInsets.all(20),
          child: TextField
                (decoration: InputDecoration(border: OutlineInputBorder(),label: Text("Enter a Task")),controller: textController,),
        ),
        
        MaterialButton(onPressed: (){
          setState(() {
            displayText = textController.text;
            TaskList.add(displayText);
            textController.clear();
          });
        },color: Colors.white,height: 50,shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),child: Text("Add Task"),),
        SizedBox(height: 20),
      Flexible(
          child: ListView.builder(itemCount: TaskList.length,itemBuilder: (context,index){
              return Row(
            children: [Expanded(child: Container(decoration: BoxDecoration(color: Colors.orange),
            padding: EdgeInsets.only(left: 20,top: 20,bottom: 20),margin: EdgeInsets.only(left: 20,top: 5),child: Text(TaskList[index]),)),
            MaterialButton(onPressed: (){
              setState(() {
                TaskList.removeAt(index);
              });
            },child:Icon(Icons.delete,color: Colors.red)) ]);
          },),
        )

        ]),
    ));
  }
}