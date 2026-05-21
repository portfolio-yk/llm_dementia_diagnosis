import 'package:dependent/component/TestView.dart';
import 'package:dependent/data/viewmodel/test_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Test2Widget extends StatelessWidget {
  Test2Widget({Key? key}) : super(key: key);
  late TestProvider? countProvider;

  @override
  Widget build(BuildContext context) {
    countProvider = Provider.of<TestProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text("Counting Provider"),
      ),
      body: TestView(),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () => countProvider!.add(),
          ),
          IconButton(
            icon: Icon(Icons.remove),
            onPressed: () => countProvider!.subtract(),
          ),
        ],
      ),
    );
  }
}