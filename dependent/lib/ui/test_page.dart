import 'package:dependent/component/TestView.dart';
import 'package:dependent/data/viewmodel/test_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TestWidget extends StatelessWidget {
  TestWidget({Key? key}) : super(key: key);
  late TestProvider? countProvider;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (BuildContext context) => countProvider = TestProvider(),
        child: Scaffold(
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
        )
    );
  }
}
