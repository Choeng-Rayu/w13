import 'package:flutter/material.dart';

class GroceriesSearch extends StatelessWidget {
  GroceriesSearch({super.key, required groceriesId});

  String? groceriesList;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.green[400],
      // child: Center(child: Text("Feeds for classroom $classroomId")),
    );
  }
}
