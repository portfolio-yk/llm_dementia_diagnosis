class DementiaScore {
  late double sense;
  late double cognition;
  late double conversation;
  late double stuttering;
  late double memory;
  late double dailylife;

  DementiaScore({
    required this.sense,
    required this.cognition,
    required this.conversation,
    required this.stuttering,
    required this.memory,
    required this.dailylife
  });

  DementiaScore.fromJson(Map<String, dynamic> json){
    sense = json['sense'] != null ? double.parse(json['sense']) : 0.0;
    cognition = json['cognition'] != null ? double.parse(json['cognition']) : 0.0;
    conversation = json['conversation'] != null ? double.parse(json['conversation']) : 0.0;
    stuttering = json['stuttering'] != null ? double.parse(json['stuttering']) : 0.0;
    memory = json['memory'] != null ? double.parse(json['memory']) : 0.0;
    dailylife = json['dailylife'] != null ? double.parse(json['dailylife']) : 0.0;
  }

  DementiaStatus toStatus() {
    bool isSense = sense > 10.0;
    bool isCognition = cognition > 10.0;
    bool isConversation = conversation > 10.0;
    bool isStuttering = stuttering > 10.0;
    bool isMemory = memory > 10.0;
    bool isDailylife = dailylife > 10.0;

    return DementiaStatus(
        sense: isSense,
        cognition: isCognition,
        conversation: isConversation,
        stuttering: isStuttering,
        memory: isMemory,
        dailylife: isDailylife
    );

  }
}

class DementiaStatus {
  bool sense;
  bool cognition;
  bool conversation;
  bool stuttering;
  bool memory;
  bool dailylife;

  DementiaStatus({
    required this.sense,
    required this.cognition,
    required this.conversation,
    required this.stuttering,
    required this.memory,
    required this.dailylife
  });

  toDanger() {
    int senseCount = sense ? 1 : 0;
    int cognitionCount = cognition ? 1 : 0;
    int conversationCount = conversation ? 1 : 0;
    int stutteringCount = stuttering ? 1 : 0;
    int memoryCount = memory ? 1 : 0;
    int dailylifeCount = dailylife ? 1 : 0;

    int dangerCount = senseCount + cognitionCount + conversationCount + stutteringCount + memoryCount + dailylifeCount;

    if(dangerCount < 2){
      return 0;
    } else if(dangerCount < 4) {
      return 1;
    } else {
      return 2;
    }
  }
}
