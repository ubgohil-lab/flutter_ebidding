import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/MyWidgetWithState.dart';


void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: MyWidgetWithState(),
        appBar: AppBar(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          title: Center(child: Text("My Application"),),
        ),
      ),
    ),
  );
}
