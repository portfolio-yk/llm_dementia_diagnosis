import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:supporter_app/model/message.dart';
import 'package:supporter_app/viewmodel/global_provider.dart';

class AlarmItem extends StatelessWidget {
  final String text;
  final String time;
  void Function() close;
  Future<bool> Function(String) click;

  AlarmItem(
      {super.key,
      required this.text,
      required this.time,
      required this.close,
      required this.click});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 132,
      margin: const EdgeInsets.all(8),
      decoration: ShapeDecoration(
        color: Color(0xFFF9F9F9),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: Stack(
        children: [
          Column(children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.only(left: 20, top: 45),
                width: double.infinity,
                height: 30,
                child: Text(
                  text,
                  style: const TextStyle(
                    color: Color(0xFF161616),
                    fontSize: 18,
                    fontFamily: 'Pretendard',
                    fontWeight: FontWeight.w500,
                    height: 0.09,
                    letterSpacing: -0.36,
                  ),
                ),
              ),
            ),
            Row(
              children: [
                Container(
                    height: 38,
                    width: 270,
                    margin: const EdgeInsets.all(8),
                    decoration: ShapeDecoration(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        side: const BorderSide(
                            width: 2, color: Color(0xFFEAEAEA)),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(width: 10),
                          const Icon(Icons.alarm, color: Color(0xFF545454)),
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 2,
                            child: Text(
                              time,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Color(0xFF545454),
                                fontSize: 16,
                                fontFamily: 'Pretendard',
                                fontWeight: FontWeight.w400,
                                letterSpacing: -0.16,
                              ),
                            ),
                          ),
                        ])),
                InkWell(
                  child: Container(
                    width: 87,
                    height: 42,
                    decoration: ShapeDecoration(
                      color: Color(0xFFFF910F),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Center(
                        child: Text(
                      "즉시 발송",
                      style: const TextStyle(
                        color: Color(0xFFFFFFFF),
                        fontSize: 14,
                        fontFamily: 'Pretendard',
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.36,
                      ),
                    )),
                  ),
                  onTap: () => sendMessage(text),
                )
              ],
            )
          ]),
          Positioned(
            right: 0,
            child: IconButton(
                onPressed: close,
                icon: const Icon(
                  Icons.close,
                  color: Colors.black,
                )),
          )
        ],
      ),
    );
  }

  sendMessage(String message) {
    click(message).then((bool result) {
      if (result == true) {
        close();
      }
    });
  }
}
