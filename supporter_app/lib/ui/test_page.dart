import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supporter_app/model/alarm.dart';
import 'package:supporter_app/model/message.dart';
import 'package:supporter_app/viewmodel/alarm_data_provider.dart';
import 'package:supporter_app/component/alarm_item.dart';
import 'package:supporter_app/viewmodel/global_provider.dart';

class TestWidget extends StatelessWidget {
  TestWidget({Key? key}) : super(key: key);
  late GlobalProvider? globalProvider;
  late AlarmDataProvider? alarmDataProvider;
  late List<Alarm> alarmData;

  @override
  Widget build(BuildContext context) {
    globalProvider = Provider.of<GlobalProvider>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(children: [
        Container(
          width: 130,
          height: 25,
          margin: const EdgeInsets.all(3),
          padding: const EdgeInsets.all(9),
          child: FittedBox(
            fit: BoxFit.fitWidth,
            child: Text("음성 알림 저장소",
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
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
          ),
        ),
        Expanded(
          flex: 10,
          child: ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: globalProvider!.alarmData.length,
            itemBuilder: (context, index) {
              return Container(
                  child: AlarmItem(
                      text: globalProvider!.alarmData[index].message,
                      time: globalProvider!.alarmData[index].time,
                      close: () => globalProvider!.remove(index),
                      click: (String message) => globalProvider!.repository.sendMessage(Message(text: message, talkId: index)),
                  ),
              );
            },
          ),
          ),
      ]),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Color(0xffFF920F),
        onPressed: () => FlutterDialog(context),
        label: Text("새로운 음성 알림 추가하기", style: TextStyle(color: Colors.white)),
        icon: Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  void FlutterDialog(BuildContext context) {
    alarmDataProvider = Provider.of<AlarmDataProvider>(context, listen: false);
    final _hours = List.generate(12, (index) => index + 1);
    final _minutes = List.generate(60, (index) => index + 1);
    final amPm = ['AM', 'PM'];

    var message = '';
    showDialog(
        context: context,
        builder: (BuildContext context) => ChangeNotifierProvider.value(
            value: alarmDataProvider!,
            child: Consumer<AlarmDataProvider>(
                builder: (context, model, child) => AlertDialog(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0)),
                      title: Column(
                        children: <Widget>[
                          Text("음성 알림 추가", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                        ],
                      ),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Container(
                            width: 140,
                            child: TextField(
                              style: TextStyle(fontSize: 15),
                              decoration: new InputDecoration(
                                  border: InputBorder.none,
                                  focusedBorder: InputBorder.none,//검색 아이콘 추가
                                  hintText: '메세지를 입력하세요.'
                              ),
                              onChanged: (text) {
                                print(text);
                                message = text;
                              },
                            ),
                          ),
                          SizedBox(height: 10),
                          Container(
                             child: Row(
                               children: [
                                 Expanded(
                                   flex : 1,
                                     child: DropdownButton(
                                       underline: SizedBox(),
                                       value: alarmDataProvider!.amPm,
                                       items: amPm
                                           .map((e) => DropdownMenuItem(
                                         value: e,
                                         // 선택 시 onChanged 를 통해 반환할 value
                                         child: Text(e, style: TextStyle(fontSize: 33)),
                                       ))
                                           .toList(),
                                       onChanged: (value) {
                                         alarmDataProvider!.setAmPm(value!);
                                       },
                                     )),
                                 Expanded(
                                     flex : 1,
                                     child: DropdownButton(
                                       underline: SizedBox(),
                                       value: alarmDataProvider!.hour,
                                       items: _hours
                                           .map((e) => DropdownMenuItem(
                                         value: e.toString().padLeft(2, "0"),
                                         // 선택 시 onChanged 를 통해 반환할 value
                                         child: Text(
                                             e.toString().padLeft(2, "0"), style: TextStyle(fontSize: 35)),
                                       ))
                                           .toList(),
                                       onChanged: (value) {
                                         alarmDataProvider!.setHour(value!);
                                       },
                                     )),
                                 Expanded(
                                     flex : 1,
                                     child: DropdownButton(
                                       underline: SizedBox(),
                                       value: alarmDataProvider!.minute,
                                       items: _minutes
                                           .map((e) => DropdownMenuItem(
                                         value: e.toString().padLeft(2, "0"),
                                         // 선택 시 onChanged 를 통해 반환할 value
                                         child: Text(
                                             e.toString().padLeft(2, "0"), style: TextStyle(fontSize: 35)),
                                       ))
                                           .toList(),
                                       onChanged: (value) {
                                         alarmDataProvider!.setMinute(value!);
                                       },
                                     )
                                 ),
                               ],
                             ),
                           ),



                        ],
                      ),
                      actions: <Widget>[
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFFFF920F)),
                            child: Text("확인"),
                            onPressed: () {
                              if (message == '') return;
                              addAlarm(
                                  message,
                                  alarmDataProvider!.amPm,
                                  alarmDataProvider!.hour,
                                  alarmDataProvider!.minute);
                              Navigator.pop(context);
                            }),
                      ],
                    ))));
  }

  addAlarm(String message, String amPm, String hour, String minute) {
    final timeString = "$amPm $hour:$minute";
    globalProvider!.add(message, timeString);
  }
}
