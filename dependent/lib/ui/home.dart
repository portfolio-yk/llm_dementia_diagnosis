import 'package:dependent/data/viewmodel/bottom_navigation_provider.dart';
import 'package:dependent/ui/chat_page.dart';
import 'package:dependent/ui/test2_page.dart';
import 'package:dependent/ui/test_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => HomeState();
}

class HomeState extends State<Home> {


  @override
  void initState() {
    super.initState();
  }

  late BottomNavigationProvider _bottomNavigationBar;

  Widget _bottomNavigationBarWidget() {
    return BottomNavigationBar(
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.schedule),
          label: 'Count',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.chat),
          label: 'Chat',
        ),
      ],
      currentIndex: _bottomNavigationBar.currentNavigationIndex,
      selectedItemColor: Colors.amber[800],
      onTap: (index) {
        print(index);
        _bottomNavigationBar.updatePage(index);
      },
    );
  }

  Widget _navigationBody() {
    switch (_bottomNavigationBar.currentNavigationIndex) {
      case 0:
        return TestWidget();
      case 1:
        return Test2Widget();
      case 2:
        return ChatPage();
    }
    return Container();
  }

  @override
  Widget build(BuildContext context) {
    _bottomNavigationBar = Provider.of<BottomNavigationProvider>(context);

    return Scaffold(
      body: _navigationBody(),
      bottomNavigationBar: _bottomNavigationBarWidget(),
      /*bottomNavigationBar: Consumer<BottomNavigationProvider>(
        // listen false 일때
        builder: (BuildContext context, BottomNavigationProvider value,
            Widget child) {
          return _bottomNavigationBarWidget();
        },
      ),*/
    );
  }
}
