import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class blankpage4 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Blank"),
      ),
      body: Center(
        child: Text("หน้าว่าง"),
      ),
    );
  }

}