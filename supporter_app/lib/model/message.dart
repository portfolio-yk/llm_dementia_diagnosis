class Message {
  String text;
  int talkId;

  Message({required this.text, required this.talkId});

  Map<String, String> toJson() {
    Map<String, String> data = {};
    data["text"] = text;
    data["talkID"] = talkId.toString();
    return data;
  }
}