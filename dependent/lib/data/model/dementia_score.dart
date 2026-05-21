class DementiaScore {
  double sense;
  double cognition;
  double conversation;
  double stuttering;
  double memory;
  double dailylife;

  DementiaScore({
    required this.sense,
    required this.cognition,
    required this.conversation,
    required this.stuttering,
    required this.memory,
    required this.dailylife
  });

  Map<String, String> toJson(){
    final Map<String, String> data = <String, String>{};
    data['sense'] = sense.toString();
    data['cognition'] = cognition.toString();
    data['conversation'] = conversation.toString();
    data['stuttering'] = stuttering.toString();
    data['memory'] = memory.toString();
    data['dailylife'] = dailylife.toString();
    return data;
  }
}
