import 'package:flutter/material.dart';

class DementiaStatusItem extends StatelessWidget {
  String text;
  bool status;

  DementiaStatusItem({required this.text, required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: EdgeInsets.all(4),
        decoration: ShapeDecoration(
          color: Color(getStatusColor(status)[0]),
          shape: RoundedRectangleBorder(
            side: BorderSide(width: 1, color: Color(getStatusColor(status)[1])),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child:Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(getStatusColor(status)[2]),
              fontSize: 15,
              fontFamily: 'Pretendard',
              fontWeight: FontWeight.w500,
              letterSpacing: -0.15,
            ),
          ),
        )
    );
  }

  getStatusColor(bool status) {
    return status ? [0xFFFFF8F0, 0xFFFFDAAE, 0xFFFF910F] : [0xFFFFFFFF, 0xFFEAEAEA, 0xFF545454];
  }
}