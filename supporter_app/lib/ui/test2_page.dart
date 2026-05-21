import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supporter_app/component/dementia_status_item.dart';
import 'package:supporter_app/model/dementia_score.dart';
import 'package:supporter_app/viewmodel/global_provider.dart';

class Test2Widget extends StatelessWidget {
  late GlobalProvider globalProvider;
  Test2Widget({super.key});

  @override
  Widget build(BuildContext context) {
    globalProvider = Provider.of<GlobalProvider>(context);

    return RefreshIndicator(
      onRefresh: () async {
        globalProvider.setDementiaScore();
      },
      color: Color(0xFFFF9A20),
      child: CustomScrollView(
        slivers: <Widget>[
          SliverFillRemaining(
            child: Scaffold(
                backgroundColor: Colors.white,
                body: Center(
                  child: Column(children: [
                    Expanded(
                      flex: 2,
                      child: Container(
                        width: 100,
                        height: 25,
                        margin: const EdgeInsets.all(3),
                        padding: const EdgeInsets.all(9),
                        child: FittedBox(
                          fit: BoxFit.fitWidth,
                          child: Text("치매 위험도",
                              style: TextStyle(
                                fontFamily: "Pretendard",
                                color: Color(0xFF7D7D7D),
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                letterSpacing: -0.26,
                              )),
                        ),
                        decoration: ShapeDecoration(
                          color: Color(0xFFFAFAFA),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(2)),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 7,
                      child: Container(
                        margin: EdgeInsets.only(top: 50),
                        child: Column(
                          children: [
                            Text('라이프님의 치매위험도는',
                                style: TextStyle(
                                  color: Color(0xFF161616),
                                  fontSize: 24,
                                  fontFamily: 'Pretendard',
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: -0.48,
                                )),
                            Text.rich(
                              TextSpan(children: [
                                DementiaText(globalProvider.dangerDementia),
                                TextSpan(
                                  text: '입니다.',
                                  style: TextStyle(
                                    color: Color(0xFF161616),
                                    fontSize: 24,
                                    fontFamily: 'Pretendard',
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.48,
                                  ),
                                ),
                              ]),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 12,
                      child: Container(
                        padding: EdgeInsets.only(left: 8, right: 8),
                        child: Column(
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  Expanded(
                                    child: DementiaStatusItem(
                                        text: "대화 어색 정도",
                                        status: globalProvider
                                            .dementiaStatus.sense),
                                  ),
                                  Expanded(
                                    child: DementiaStatusItem(
                                        text: "기억력 저하",
                                        status: globalProvider
                                            .dementiaStatus.memory),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Row(
                                children: [
                                  Expanded(
                                    child: DementiaStatusItem(
                                        text: "간투사 빈도",
                                        status: globalProvider
                                            .dementiaStatus.stuttering),
                                  ),
                                  Expanded(
                                    child: DementiaStatusItem(
                                        text: "일상생활 지장",
                                        status: globalProvider
                                            .dementiaStatus.dailylife),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Row(
                                children: [
                                  Expanded(
                                    child: DementiaStatusItem(
                                        text: "인지능력 저하",
                                        status: globalProvider
                                            .dementiaStatus.cognition),
                                  ),
                                  Expanded(
                                    child: Container(),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Container(color: Color(0xFFFAFAFA), height: 1),
                    ),
                    Expanded(
                        flex: 15,
                        child: Container(
                          child: Column(
                            children: [
                              Container(
                                margin: EdgeInsets.only(top: 20, bottom: 20),
                                child: Text(
                                  '주변 치매진단 가능 의원',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Color(0xFF161616),
                                    fontSize: 18,
                                    fontFamily: 'Pretendard',
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: -0.40,
                                  ),
                                ),
                              ),
                              Expanded(
                                  child: Container(
                                margin: EdgeInsets.all(20),
                                child: Image.asset("assets/map.png"),
                              ))
                            ],
                          ),
                        )),
                  ]),
                )),
          )
        ],
      ),
    );
  }

  DementiaText(int dangerDementia) {
    var dangerText = "경고";
    var color = Color(0xFFFF9A20);
    switch (dangerDementia) {
      case 0:
        dangerText = "정상";
        color = Colors.green;
        break;
      case 1:
        dangerText = "경고";
        color = Color(0xFFFF9A20);
        break;
      case 2:
        dangerText = "위험";
        color = Colors.red;
    }
    return TextSpan(
        text: dangerText,
        style: TextStyle(
          color: color,
          fontSize: 24,
          fontFamily: 'Pretendard',
          fontWeight: FontWeight.w700,
          letterSpacing: -0.48,
        ));
  }
}
