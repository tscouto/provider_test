



import 'package:bloc_dart/page/layout.dart';
import 'package:flutter/material.dart';

class Homepage  extends StatefulWidget{
 Homepage({Key? key, this.title}) : super(key: key);

  final String? title;

  static String tag = '/home';
    
  @override
  _MyHomePageState createState() => _MyHomePageState();
} 

class _MyHomePageState extends State<Homepage> {

  int _counter = 0;

  void _incrementCounter() {
    setState(() {
        _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    var content = Center(
      child:  Column(
        mainAxisAlignment: MainAxisAlignment.center,
    
      children: <Widget>[
      Text('You have pushed the button this many times:'),
      Text('$_counter', style: Theme.of(context).textTheme.titleLarge),
    ],
  ),
      
    );

    return Layout.render(
      context,
      content:content,
      floatingActionButton: FloatingActionButton(onPressed: _incrementCounter,
      tooltip: 'Increment',
      child: Icon(Icons.add),)
    );

  }

}