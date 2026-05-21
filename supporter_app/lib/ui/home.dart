import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supporter_app/viewmodel/bottom_navigation_provider.dart';
import 'package:supporter_app/ui/test2_page.dart';
import 'package:supporter_app/ui/test_page.dart';
import 'package:supporter_app/viewmodel/global_provider.dart';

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
  late GlobalProvider _globalProvider;

  Widget _bottomNavigationBarWidget() {
    return BottomNavigationBar(
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(
          icon: Icon(Icons.alarm),
          label: '음성 알림 저장소',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.sd_card_alert_outlined),
          label: '치매 위험도',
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
    }
    return Container();
  }

  @override
  Widget build(BuildContext context) {
    _bottomNavigationBar = Provider.of<BottomNavigationProvider>(context);
    _globalProvider = Provider.of<GlobalProvider>(context);
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text("리멤버라이프",
            style: TextStyle(
                fontFamily: "Pretendard",
                color: Color(0xFF161616),
              fontSize: 20,
              fontWeight: FontWeight.w500,
              letterSpacing: -0.20,
            )
        ),
        centerTitle: true,
        actions: const [
          IconButton(icon: Icon(Icons.menu, color: Colors.black,), onPressed: null),
        ],
      ),
      body: _navigationBody(),
      bottomNavigationBar: _bottomNavigationBarWidget(),
    );
  }
}
