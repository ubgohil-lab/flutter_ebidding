import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/ProfileData.dart';
import 'package:http/http.dart' as http;

class MyWidgetWithState extends StatefulWidget {
  const MyWidgetWithState({super.key});

  @override
  State<MyWidgetWithState> createState() => MyWidgetWithStateState();
}

class MyWidgetWithStateState extends State<MyWidgetWithState> {
  List<Profiledata> myList = [Profiledata(name: "test", email: "test", phone: "test")];

  Future<void> getDataFromAPI() async {
    var url = Uri.https('jsonplaceholder.typicode.com', 'users');
    var response = await http.get(url);

    List<Map<String, dynamic>> rawList = List<Map<String, dynamic>>.from(
      jsonDecode(response.body),
    );

    List<Profiledata> l3 = rawList
        .map(
          (element) => Profiledata(
            name: element["name"],
            email: element["email"],
            phone: element["phone"],
          ),
        )
        .toList();

    setState(() {
      myList = l3;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: EdgeInsets.all(8),
      child: Column(
        spacing: 16,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            alignment: AlignmentGeometry.bottomCenter,
            children: [
              Icon(Icons.account_box_rounded, size: 128),
              Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.green,
                  border: Border.all(color: Colors.green),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  "Active",
                  style: TextStyle(color: Colors.white, fontSize: 10),
                ),
              ),
            ],
          ),
          OutlinedButton(
            onPressed: getDataFromAPI,
            child: Text("Refresh Details"),
          ),
          ListView.builder(
            
            itemCount: myList.length,
            itemBuilder: (context, index) {
              Profiledata p = myList[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.blueAccent,
                    child: Text(
                      p.name[0],
                    ), // Shows the first letter of the name
                  ),

                  title: Text(p.name),
                  subtitle: Text(p.email),
                  trailing: Icon(Icons.edit),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
