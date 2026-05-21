class Test {
  late String deviceNo;

  Test.fromJson(Map<String, dynamic> json){
    deviceNo = json['deviceNo'];
  }

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = <String, dynamic>{};
    data['deviceNo'] = deviceNo;
    return data;
  }
}