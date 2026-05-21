import 'package:dependent/data/viewmodel/test_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TestView extends StatelessWidget {
  const TestView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        Provider.of<TestProvider>(context).count.toString(),
      ),
    );
  }
}