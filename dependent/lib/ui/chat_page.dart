import 'package:dependent/core/base/base_repository.dart';
import 'package:dependent/data/model/chat_message.dart';
import 'package:dependent/data/model/dementia_score.dart';
import 'package:dependent/data/model/gpt_request.dart';
import 'package:dependent/data/repository/gpt_repository.dart';
import 'package:dependent/data/repository/my_repository.dart';
import 'package:dependent/data/viewmodel/message_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ChatPage extends StatefulWidget {
  @override
  _ChatPageState createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  late MessageProvider messageProvider;

  ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    messageProvider = Provider.of<MessageProvider>(context);


    return Scaffold(
        appBar: AppBar(
          title: Text("Chat Detail"),
        ),
        body: Column(
          children: [
            Expanded(
              flex: 10,
              child: Stack(
                children: <Widget>[
                  ListView.builder(
                      controller: _scrollController,
                      itemCount: messageProvider.messages.length,
                      shrinkWrap: true,
                      padding: EdgeInsets.only(top: 10, bottom: 10),
                      //physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return Container(
                            padding: EdgeInsets.only(
                                left: 16, right: 16, top: 10, bottom: 10),
                            child: Align(
                              alignment: messageProvider.messages[index].type == 'receiver'
                                  ? Alignment.topLeft
                                  : Alignment.topRight,
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: (messageProvider.messages[index].type == "receiver"
                                      ? Colors.grey.shade200
                                      : Colors.blue[200]),
                                ),
                                padding: EdgeInsets.all(16),
                                child: Text(
                                  messageProvider.messages[index].content,
                                  style: TextStyle(fontSize: 15),
                                ),
                              ),
                            ));
                      })
                ],
              ),
            ),
            Expanded(
                flex: 1,
                child: Container(
                  margin: EdgeInsets.all(10),
                  child: ElevatedButton(
                    onPressed: () {
                      sendMessage();
                    },
                    child: Text('시작'),
                  ),
                )),
          ],
        ));
  }

  sendMessage() {
    ChatMessage message = ChatMessage(content: "뭐하세요?", type: "sender");
    messageProvider.addMessage(message);

    receiveMessage(message);

    moveToScroll();
  }

  receiveMessage(ChatMessage message) async {
    List<GptMessage> conversation = messageProvider.gptMessageList;

    String answer = await BaseRepository.instance.sendConversation(conversation);

    messageProvider.addMessage(ChatMessage(content: answer, type: "receiver"));
  }

  finishConversation() async {
    List<GptMessage> conversation = messageProvider.gptMessageList;

    DementiaScore dementiaScore = calculateScore(conversation);
    bool response = await MyRepository.instance.insertScore(dementiaScore);

    if(!response) {
      //TODO 에러처리
    }
  }

  calculateScore(List<GptMessage> conversation) {
    double sense = 0.0;
    double cognition = 0.0;
    double conversation = 0.0;
    double stuttering = 0.0;
    double memory = 0.0;
    double dailylife = 0.0;

    DementiaScore dementiaScore = DementiaScore(sense: sense, cognition: cognition, conversation: conversation, stuttering: stuttering, memory: memory, dailylife: dailylife);

    return dementiaScore;
  }

  moveToScroll() {
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent,
      curve: Curves.easeOut,
      duration: const Duration(milliseconds: 500),
    );
  }
}

